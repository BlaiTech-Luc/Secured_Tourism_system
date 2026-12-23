import psql, {Schema} from 'postgresql-client';

const userSchema = new Schema({
    user_id: {
        type: String,
        required: true,
        unique: true
    },
    name: {
        type: String,
        required: true,
        unique: true
    },
    d_o_b: {
        type: String,
        required: true
    },
     email: {
        type: String,
        required: true,
        unique: true
    },
    password: {
        type: String,
        required: true
    },
    contact: {
        type: String,
        required: true,
        unique: true
    },
    gender: {
        type: String,
        required: true
    },
    address: {
        type: String,
        required: true
    }
});
const citySchema = new Schema({
    city_id: {
        type: String,
        required: true,
        unique: true
    },
    name: {
        type: String,
        required: true,
        unique: true
    },
    region: {
        type: String,
        required: true
    }
});

const featSchema = new Schema({
    feat_id: {
        type: String,
        required: true,
        unique: true
    },
    name: {
        type: String,
        required: true,
        unique: true
    },
    peculiarity: {
        type: String,
        required: true
    },
     history: {
        type: String,
        required: true,
        unique: true
    }
});

const groupSchema = new Schema({
    group_id: {
        type: String,
        required: true,
        unique: true
    },
    name: {
        type: String,
        required: true,
        unique: true
    },
    size: {
        type: String,
        required: true
    }
});

const siteSchema = new Schema({
    site_id: {
        type: String,
        required: true,
        unique: true
    },
    name: {
        type: String,
        required: true,
        unique: true
    },
    category: {
        type: String,
        required: true
    },
    week_hours: {
        type: BigInt,
        required: true,
        unique: false
    },
    pricing: {
        type: BigInt,
        required: true,
        unique: false
    }
});

const successSchema = new Schema({
    group_id: {
        type: String,
        required: true,
        unique: false
    },
    user_id: {
        type: String,
        required: true,
        unique: false
    },
    site_id: {
        type: BigInt,
        required: true
    },
    time_creation: {
        type: String,
        required: true
    }
});

const travelAgencySchema = new Schema({
    agency_id: {
        type: String,
        required: true,
        unique: true
    },
    name: {
        type: String,
        required: true,
        unique: true
    },
    city_id: {
        type: BigInt,
        required: true
    }
});


/*
const groupSchema = new Schema({
    group_id: {
        type: String,
        required: true,
        unique: true
    },
    name: {
        type: String,
        required: true,
        unique: true
    },
    size: {
        type: String,
        required: true
    }
});
*/


const usersvisitsiteSchema = new Schema({
    users_user_id: {
        type: String,
        required: true,
        unique: true
    },
    site_site_id: {
        type: String,
        required: true,
        unique: true
    },
    time_stamp: {
        type: daterange,
        required: true
    }
});