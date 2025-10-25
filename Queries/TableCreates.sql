-- PostgreSQL Database Setup for FindYourVote-NJ
-- Run this script after creating your database: CREATE DATABASE findyourvote;

-- House Districts table
CREATE TABLE House_Districts (
    District_ID SERIAL PRIMARY KEY,
    District_Number INT NOT NULL,
    Population INT,
    Geographic_Boundaries TEXT, -- Store GeoJSON as text (can use PostGIS if needed later)
    Last_Updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT UQ_House_District UNIQUE (District_Number)
);

-- House Candidates table
CREATE TABLE House_Candidates (
    Candidate_ID SERIAL PRIMARY KEY,
    District_ID INT NOT NULL,
    Name VARCHAR(100) NOT NULL,
    Party VARCHAR(50),
    Incumbent BOOLEAN DEFAULT FALSE,
    Election_Year INT NOT NULL,
    Biography TEXT,
    Website VARCHAR(255),
    Contact_Info VARCHAR(500),
    Image_URL VARCHAR(500),
    FOREIGN KEY (District_ID) REFERENCES House_Districts(District_ID)
);

-- Create index after table creation
CREATE INDEX IX_House_Candidate_Election_Year ON House_Candidates(Election_Year);

-- Senate Race table (no districts since it's statewide)
CREATE TABLE Senate_Race (
    Race_ID SERIAL PRIMARY KEY,
    Election_Year INT NOT NULL,
    State_Name VARCHAR(50) DEFAULT 'New Jersey',
    Geographic_Boundaries TEXT, -- Store GeoJSON as text
    Last_Updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT UQ_Senate_Race UNIQUE (Election_Year)
);

-- Senate Candidates table
CREATE TABLE Senate_Candidates (
    Candidate_ID SERIAL PRIMARY KEY,
    Race_ID INT NOT NULL,
    Name VARCHAR(100) NOT NULL,
    Party VARCHAR(50),
    Incumbent BOOLEAN DEFAULT FALSE,
    Election_Year INT NOT NULL,
    Biography TEXT,
    Website VARCHAR(255),
    Contact_Info VARCHAR(500),
    Image_URL VARCHAR(500),
    FOREIGN KEY (Race_ID) REFERENCES Senate_Race(Race_ID)
);

-- Create index after table creation
CREATE INDEX IX_Senate_Candidate_Election_Year ON Senate_Candidates(Election_Year);

-- Elections table (covers both House and Senate)
CREATE TABLE Elections (
    Election_ID SERIAL PRIMARY KEY,
    Election_Type VARCHAR(20) NOT NULL CHECK (Election_Type IN ('House', 'Senate')),
    Election_Year INT NOT NULL,
    Election_Date DATE NOT NULL,
    Registration_Deadline DATE,
    Early_Voting_Start DATE,
    Early_Voting_End DATE
);

-- Create indexes after table creation
CREATE INDEX IX_Election_Date ON Elections(Election_Date);
CREATE INDEX IX_Registration_Deadline ON Elections(Registration_Deadline);

-- Optional: Sources table for data verification
CREATE TABLE Sources (
    Source_ID SERIAL PRIMARY KEY,
    Entity_Type VARCHAR(20) NOT NULL CHECK (Entity_Type IN ('House_District', 'House_Candidate', 'Senate_Race', 'Senate_Candidate')),
    Entity_ID INT NOT NULL,
    Source_URL VARCHAR(500),
    Source_Name VARCHAR(200) NOT NULL,
    Last_Verified TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    Notes TEXT
);
