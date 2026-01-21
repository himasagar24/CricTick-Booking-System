package com.DAO;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

import com.DTO.Match;
import com.DTO.SeatInfo;
import com.DTO.StandInfo;
import com.DTO.Tournament;
import com.DTO.users;
import com.establish.connect;

public class DBLogic {
	static Connection con;
	 

	public static String insertData(String email, String pass, String name, long phone) throws SQLException {

		Connection con = connect.getConnection();
		String data = "insert into users (email,password,name,phone) values(?,?,?,?)";
		PreparedStatement pt = con.prepareStatement(data);
		pt.setString(1, email);
		pt.setString(2, pass);
		pt.setString(3, name);
		pt.setLong(4, phone);

		int a = pt.executeUpdate();

		if (a > 0) {
			return "success";
		}
		return "fail";
	}
	
	public static void bookSeats(
	        int matchId,
	        String stadium,
	        String standName,
	        int[] seatNumbers
	) throws SQLException {

	    Connection con = connect.getConnection();
	    con.setAutoCommit(false);

	    try {
	        // 1️⃣ Get stand_id
	        String standSql =
	            "SELECT stand_id FROM stands WHERE stand_name=? AND stadium_name=?";
	        PreparedStatement ps1 = con.prepareStatement(standSql);
	        ps1.setString(1, standName);
	        ps1.setString(2, stadium);

	        ResultSet rs = ps1.executeQuery();
	        if (!rs.next()) {
	            throw new SQLException("Stand not found");
	        }
	        int standId = rs.getInt("stand_id");

	        // 2️⃣ Insert seats (ignore duplicates)
	        String seatSql =
	            "INSERT INTO seats (match_id, stand_id, seat_number, status) " +
	            "SELECT ?, ?, ?, 'BOOKED' " +
	            "WHERE NOT EXISTS (" +
	            " SELECT 1 FROM seats " +
	            " WHERE match_id=? AND stand_id=? AND seat_number=?" +
	            ")";

	        PreparedStatement ps2 = con.prepareStatement(seatSql);

	        for (int seat : seatNumbers) {
	            ps2.setInt(1, matchId);
	            ps2.setInt(2, standId);
	            ps2.setInt(3, seat);
	            ps2.setInt(4, matchId);
	            ps2.setInt(5, standId);
	            ps2.setInt(6, seat);
	            ps2.addBatch();
	        }

	        ps2.executeBatch();
	        con.commit();

	    } catch (SQLException e) {
	        con.rollback();
	        throw e;
	    } finally {
	        con.setAutoCommit(true);
	    }
	}
	public static Match getMatchById(int matchId) throws SQLException {

	    Connection con = connect.getConnection();
	    String sql = "select * from matches where id = ?";
	    PreparedStatement pt = con.prepareStatement(sql);
	    pt.setInt(1, matchId);

	    ResultSet rs = pt.executeQuery();

	    if (rs.next()) {
	        return new Match(
	                rs.getInt(1),
	                rs.getString(2),
	                rs.getString(3),
	                rs.getTimestamp(4).toLocalDateTime(),
	                rs.getInt(5),
	                rs.getString(6)
	        );
	    }
	    return null;
	}
	public static List<StandInfo> getStadiumData(int matchId, String stadium)
	        throws SQLException {

	    List<StandInfo> result = new ArrayList<>();

	    Connection con = connect.getConnection();

	    String sql =
	        "SELECT s.stand_id, s.stand_name, s.capacity, se.seat_number " +
	        "FROM stands s " +
	        "LEFT JOIN seats se ON s.stand_id = se.stand_id " +
	        "AND se.match_id = ? AND se.status = 'BOOKED' " +
	        "WHERE s.stadium_name = ? " +
	        "ORDER BY s.stand_id";

	    PreparedStatement ps = con.prepareStatement(sql);
	    ps.setInt(1, matchId);
	    ps.setString(2, stadium);

	    ResultSet rs = ps.executeQuery();

	    int currentStandId = -1;
	    StandInfo current = null;

	    while (rs.next()) {
	        int standId = rs.getInt("stand_id");

	        if (standId != currentStandId) {
	            currentStandId = standId;

	            current = new StandInfo(
	                standId,
	                rs.getString("stand_name"),
	                rs.getInt("capacity"),
	                new ArrayList<>()
	            );
	            result.add(current);
	        }

	        int seat = rs.getInt("seat_number");
	        if (!rs.wasNull()) {
	            current.getBookedSeats().add(seat);
	        }
	    }
	    return result;
	}



	public static users fetch(String email, String pass) throws SQLException {

		con = connect.getConnection();
		String data = "select * from users where email=?";
		PreparedStatement pt = con.prepareStatement(data);
		pt.setString(1, email);

		ResultSet rs = pt.executeQuery();
		users u;

		if (rs.next()) {

			u = new users(rs.getString("name"), rs.getString("email"), rs.getInt("id"), rs.getString("role"),
					rs.getString("password"), rs.getLong("phone"));

			System.out.println(u.getEmail());

			if (u.getPass().equals(pass)) {
				return u;
			}
		}
		return null;

	}
	
	public static List getTournaments() throws SQLException {
		List <Tournament> tour_list= new ArrayList<Tournament>();
		
		con=connect.getConnection();
		String data="select * from tournaments";
		PreparedStatement pt = con.prepareStatement(data);
		ResultSet rs = pt.executeQuery();
		while(rs.next()) {
			tour_list.add(new Tournament(rs.getInt(1), rs.getString(2), rs.getDate(3), rs.getDate(4), rs.getString(5)));
			
		}
		
		
		
		return tour_list;
		
	}
	
	public static String addTournament(String name, String startD, String endD) throws SQLException {
		Date start=Date.valueOf(startD);
		Date end=Date.valueOf(endD);


		Connection con = connect.getConnection();
		String data = "insert into tournaments (T_name,start_date,end_date) values(?,?,?)";
		PreparedStatement pt = con.prepareStatement(data);
		pt.setString(1, name);
		pt.setDate(2, start);
		pt.setDate(3, end);
		

		int a = pt.executeUpdate();

		if (a > 0) {
			return "success";
		}
		return "fail";
	}

	public static String addMatch(String t1, String t2, LocalDateTime date, String stadium, int tid) throws SQLException {
		// TODO Auto-generated method stub
		Connection con = connect.getConnection();
		String data = "insert into matches (team1,team2,date,t_id,stadium) values(?,?,?,?,?)";
		PreparedStatement pt = con.prepareStatement(data);
		pt.setString(1, t1);
		pt.setString(2, t2);
		pt.setTimestamp(3, Timestamp.valueOf(date));
		pt.setInt(4, tid);
		pt.setString(5, stadium);


		int a = pt.executeUpdate();

		if (a > 0) {
			return "success";
		}
		return "fail";

		
	}

	public static List<Match> getmatches() throws SQLException {
		// TODO Auto-generated method stub
		
		List<Match> l1=new ArrayList<Match>();
		
		Connection con=connect.getConnection();
		
		
		String data="select * from matches";
		PreparedStatement pt = con.prepareStatement(data);
		ResultSet rs = pt.executeQuery();
		
		while(rs.next()) {
			
			l1.add(new Match(rs.getInt(1), rs.getString(2), rs.getString(3), rs.getTimestamp(4).toLocalDateTime(), rs.getInt(5),rs.getString(6)));
			System.out.println(rs.getString(6)+" hh");
		}
		
		System.out.println(l1+"l1");
		return l1;
		
	}
	
	public static List<Match> getMatchesByTournament(int tId) throws SQLException {
	    List<Match> filteredList = new ArrayList<Match>();
	    
	    // Establishing connection using your existing connect class
	    Connection con = connect.getConnection();
	    
	    // Filtering by the t_id column as seen in your database schema
	    String sql = "SELECT * FROM matches WHERE t_id = ?";
	    PreparedStatement pt = con.prepareStatement(sql);
	    pt.setInt(1, tId);
	    
	    ResultSet rs = pt.executeQuery();
	    
	    while (rs.next()) {
	        // Constructing Match DTO using the exact column order from your schema
	        filteredList.add(new Match(
	            rs.getInt("id"),             // 1: match_id
	            rs.getString("team1"),       // 2: team1
	            rs.getString("team2"),       // 3: team2
	            rs.getTimestamp("date").toLocalDateTime(), // 4: date
	            rs.getInt("t_id"),           // 5: tournament_id
	            rs.getString("stadium")      // 6: stadium
	        ));
	    }
	    
	    return filteredList;
	}
	
	public static int getStandId(String stadium, String standName) throws SQLException {
	    Connection con = connect.getConnection();
	    String sql = "SELECT stand_id FROM stands WHERE stadium_name=? AND stand_name=?";
	    PreparedStatement ps = con.prepareStatement(sql);
	    ps.setString(1, stadium);
	    ps.setString(2, standName);
	    ResultSet rs = ps.executeQuery();
	    if (rs.next()) return rs.getInt("stand_id");
	    throw new SQLException("Stand not found");
	}
	public static List<SeatInfo> getBookingsByUser(int userId) {
	    List<SeatInfo> list = new ArrayList<>();

	    // FIX: Using seat_number instead of seat_no
	    // FIX: Concatenating team1 and team2 instead of match_name
	    String sql = "SELECT s.seat_id, s.stand_id, s.seat_number, s.status, " +
	                 "st.stand_name, m.team1, m.team2 " +
	                 "FROM bookings b " +
	                 "JOIN seats s ON b.seat_id = s.seat_id " +
	                 "JOIN stands st ON s.stand_id = st.stand_id " +
	                 "JOIN matches m ON b.match_id = m.id " +
	                 "WHERE b.user_id = ?";

	    try (Connection con = connect.getConnection();
	         PreparedStatement ps = con.prepareStatement(sql)) {

	        ps.setInt(1, userId);
	        ResultSet rs = ps.executeQuery();

	        while (rs.next()) {
	            SeatInfo seat = new SeatInfo();
	            seat.setSeatId(rs.getInt("seat_id"));
	            seat.setStandId(rs.getInt("stand_id"));
	            seat.setSeatNumber(rs.getInt("seat_number")); // Corrected column name
	            seat.setStatus(rs.getString("status"));
	            seat.setStandName(rs.getString("stand_name"));
	            // Combine teams to match your DTO requirement
	            seat.setMatchName(rs.getString("team1") + " VS " + rs.getString("team2")); 
	            list.add(seat);
	        }

	    } catch (Exception e) {
	        System.out.println("Error in getBookingsByUser: " + e.getMessage());
	        e.printStackTrace();
	    }
	    return list;
	}	public static void insertBookings(
	        int matchId,
	        int standId,
	        int[] seatNumbers,
	        int userId
	) throws SQLException {

	    Connection con = connect.getConnection();

	    String seatIdSql =
	        "SELECT seat_id FROM seats " +
	        "WHERE match_id=? AND stand_id=? AND seat_number=?";

	    String bookingSql =
	        "INSERT INTO bookings (match_id, seat_id, user_id, booked_at) " +
	        "VALUES (?, ?, ?, NOW())";

	    PreparedStatement seatPs = con.prepareStatement(seatIdSql);
	    PreparedStatement bookPs = con.prepareStatement(bookingSql);

	    for (int seat : seatNumbers) {

	        seatPs.setInt(1, matchId);
	        seatPs.setInt(2, standId);
	        seatPs.setInt(3, seat);

	        ResultSet rs = seatPs.executeQuery();
	        if (rs.next()) {
	            int seatId = rs.getInt("seat_id");

	            bookPs.setInt(1, matchId);
	            bookPs.setInt(2, seatId);
	            bookPs.setInt(3, userId);
	            bookPs.addBatch();
	        }
	    }
	    bookPs.executeBatch();
	}

	
	

}
