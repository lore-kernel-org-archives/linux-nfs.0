Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.38
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796118994;
	b=4beae3Ny0WOlf8JEUG1Rdfyq3k9FbEmLJQUeJbDLtqzo7hIPU41b2+mrhERpQQuqnrkF
	 dbEcznxu1MjmX5ezrrh97bxroRcV+tjl/y0eCksbueDrIND3AsTo29MzyoPsoM3UMcq1D
	 exyXC5XkDCqXa5uCrPbPsIoOQ+vnOrKz1MyUn5tP68qdOAFzskqRPAaDGsTDklXQXtz52
	 uEdmNYZzwO7rHe5PPgbhOha20MuT0A2PT5uC6GfHPfgiZnLzlWyTg27EkLKCG+epJ9kKg
	 hFPbD4zpzIJDHcQtzdthcUbrM+VeHqxU2VThE4QBLFQ3o0avf65zh/8XQ5OGuV8fEnw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796118994;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-ms-publictraffictype:x-ms-traffictypediagnostic:
	 x-ms-office365-filtering-correlation-id:x-ms-exchange-senderadcheck:
	 x-ms-exchange-antispam-relay:x-microsoft-antispam:
	 x-microsoft-antispam-message-info:x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=Qv6j3LYwRU6IPPW0+wUd16uo9uUl2MxBZrlvr5q7ELE=;
	b=BS/mY2Djy+XZc7eBBCtrHW//eF2ZeoN5bS0SO3mB42puJcpyR6ofprQmhmgbe0GrCsJ+
	 zNEOCCvpn4QCxGYrPo3x6EwDbVx3pJ8nP3iMtt12mi1tqz73w/G9sDDD5jgNJ0J7uzpUv
	 2xXeZN/UGLbumiu9JwQOqIQ6NXeMfmMK6dv8tGjsNuMHhDaF6qSjnT20csxp64uQ8x3gf
	 529Sm8AE8uhxVhoIuF3cDs3KII6YFkNJyM2oL70tMGz08EQUvF6R+3PiTCjrPCpnfssU3
	 TfO1BssH9gAqKmLOWHrjrhcSK4VXgHg866VECFtwlAOKJEzjDx4DnFP/D1F302rr+Rw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=saatchi.fr;
	spf=pass smtp.mailfrom=saatchi.fr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.46.38
Received: from CO1PR03CU002.outbound.protection.outlook.com (mail-westus2azon11010038.outbound.protection.outlook.com [52.101.46.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B6A606A329
	for <linux-nfs@vger.kernel.org>; Tue,  1 Dec 2026 09:56:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3B6A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=saatchi.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=saatchi.fr
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hwhN7KE5hko8i4Z3oP6yRrFRolsfiVK2GQ68psYcWNgHQfgKfbPsWYNJ+2vRtciOPT9awxbZfyVOKHntPkWZXKtEcMy5lrKmyxF2aUkUGMHJSBRgfmf+SkaqrvSk/cv6sl6SkRYfsJ+OT2aWnNTXUldiHeJ4mTyS3Eiz88FH9ECToEBThWvCYByLM8WSZ/NZNycypv2ltkhGhnAPDU0+fPlpGkvjsItCXpD4XqNzbbaFEQQ0cw80/5QT8dxoNnfb4QPcFtgilUwnsweW4MCTpBrDKuUQ7f1Aa3ZhOpp5CYmjtO3R0taljmQtY4yNHWyytFU4d4VNTXzZS/NezXABwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Qv6j3LYwRU6IPPW0+wUd16uo9uUl2MxBZrlvr5q7ELE=;
 b=yWaaEWve5pz4Nr+W7P7gHVcLy51mTjgZ5KLUbMI+dgz0vLrkK9BUTCeWDGZx+qRoRtI4KU0B7OJvCx69wz57geSTj0uCjR7a5ZeBVoVXxbG2NdLdcDrJFjHTaMmMNsYRn1fmiDURPaMdKCr9KetokSfd5DePqpJ6N+pbmxOyB4SrgDe7MzTknm3ZmXSwHeZNvSChNKmAPinNVShuKg652wqUdDt+9mOe3gu/v5f8K+Enwx1aaNFoC/OcH2TFF4+/pswd0S+E0N1RFTdQc1iph/GQizoJcT5+PSHOqDbIThjacfOlDp1CDdLB7iQqZ4XU9sddsPT80W1pUSOBG4tIVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=saatchi.fr; dmarc=pass action=none header.from=saatchi.fr;
 dkim=pass header.d=saatchi.fr; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=saatchi.fr;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=Qv6j3LYwRU6IPPW0+wUd16uo9uUl2MxBZrlvr5q7ELE=;
 b=E1gpCSk87VMvRoghZWxxgMb4+hnOjpOZ6Bp5HBCFajdTfHjCR6yDe7qyo1kmEEeKpPkts+nhQ8eXd1f9rTj6D/A+aL5AEviiLooiNSDeXa85qsWoK5SX/9cqCwIp6inBwTgkrWJbI/VdXTBEaIfe12mafODfBhMFoXzLj/LHrXv9QCqT+wDbcPtMn/PARNJnxKXXVVLitRzsaKfVDJG2zK/a/5IiBx7pksJQ3tv29USe0v0f65R4DGaN4S9xaPiNpZixl3lXZHDsAejPjMVxSzNckW6a23dAdLE5fTe+qJGmuy24OMSbfagiQ2R+m3y3eKPDZBUxXRKJ+vspef5hLQ==
Received: from SADPR02MB574770.namprd02.prod.outlook.com
 (2603:10b6:802:109::13) by DM6PR02MB797246.namprd02.prod.outlook.com
 (2603:10b6:5:31c::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 09:56:31 +0000
Received: from SADPR02MB574770.namprd02.prod.outlook.com
 ([fe80::aa4c:2f0d:2e0c:167f]) by SADPR02MB574770.namprd02.prod.outlook.com
 ([fe80::aa4c:2f0d:2e0c:167f%6]) with mapi id 15.21.0662.004; Tue, 1 Dec 2026
 09:56:31 +0000
From: Julien Leclerc <julien.leclerc@saatchi.fr>
To: "linux-nfs@vger.kernel.org" <linux-nfs@vger.kernel.org>
CC: Chuck Lever <chuck.lever@oracle.com>, Jeff Layton <jlayton@kernel.org>,
	"regressions@lists.linux.dev" <regressions@lists.linux.dev>,
	"1153524@bugs.debian.org" <1153524@bugs.debian.org>
Subject: [REGRESSION] nfsd: blocking NFSv4.2 LOCK never woken by
 CB_NOTIFY_LOCK since 6.12, cross-client waiters stall 30 s
Thread-Topic: [REGRESSION] nfsd: blocking NFSv4.2 LOCK never woken by
 CB_NOTIFY_LOCK since 6.12, cross-client waiters stall 30 s
Thread-Index: AQHdgXmnyIijsmaKck6EFOXlnhfKxA==
Date: Tue, 1 Dec 2026 09:56:31 +0000
Message-ID:
 <SADPR02MB57477008DD7FC05578586D9C93E84D2@SADPR02MB574770.namprd02.prod.outlook.com>
Accept-Language: fr-FR, en-US
Content-Language: fr-FR
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
 MSIP_Label_4844e20a-15e7-4911-b9d2-faab53fbf78b_Enabled=True;MSIP_Label_4844e20a-15e7-4911-b9d2-faab53fbf78b_SiteId=d52c9ea1-7c21-47b1-82a3-33a74b1f74b8;MSIP_Label_4844e20a-15e7-4911-b9d2-faab53fbf78b_SetDate=2026-12-01T09:56:30.810Z;MSIP_Label_4844e20a-15e7-4911-b9d2-faab53fbf78b_Name=Internal
 (Employees and Authorized Third
 Parties);MSIP_Label_4844e20a-15e7-4911-b9d2-faab53fbf78b_ContentBits=1;MSIP_Label_4844e20a-15e7-4911-b9d2-faab53fbf78b_Method=Standard;
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=saatchi.fr;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SADPR02MB574770:EE_|DM6PR02MB797246:EE_
x-ms-office365-filtering-correlation-id: 8d3ed368-088f-4ee1-0e23-08df4f916013
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|366016|1800799024|23010399003|376014|38070700021|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021123027099003|261022105027099003|261021121427099003|261022075727099003|261102130727099003|261009223027099003|18002099003|5023799004|11063799006|6133799003;
x-microsoft-antispam-message-info:
 8TKPeEoTHFcPg6q5p/tUqkTM9YQAvyla82b5CWCmIEEG8xqRrfVpDF2S1Z5/TtFHYskDqlV9NY7xEnmGg2tKynlAjVvH6LIoy3oR1aJszP9j5m0XEAExPFl1+C5znjGPkIAxd64sb6e4A6nmpJZwqLlOJTxb4RHITC5hgUdeXv+B+2hxVeHziWP1N9ajKRhX2XlkWhJtSChxuvnToDpioD/5c2QWjt6pN31mBLLwF9gYhh8raKFw0n7yXGKXfQ10oiakT6FKPwBVU13P4VzBfZyTxbyqOZ03FA71hB4PMO+FbgCSR2HGdOZVwO8PjvYtqfUrCXXyompDjpuU04qyBQcMvZucBKvovOlqpUFkJpgeB/JhR6gRZ1ZLQ+8lZcNA52CXSJH1oieT11/9HEMpDAQd8OrAmQv01LE4Jep+6freMbyEmOrsEppD8ajc67oeyCqzp8US1nYZaET/U30q78lLUjyckz6WE05+YAnZ602kLLcyRYAblF6v1RQwKh7ExhC7gOzQXgNw565stDQMbmPXpRhE/HDM2x09iEDHkVnBVE6ZYd4n9128wuEJHZot1QVaC4VuW2421C1FDNlCA7tFKGdRKXxw3jy876WgN+DdF7eNakmIXqBIY4TLvE4yvmgVSu6ma5RBS3vfV3bALa+r+5S+j7rhioxDZDhv5jc=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SADPR02MB574770.namprd02.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(38070700021)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021123027099003)(261022105027099003)(261021121427099003)(261022075727099003)(261102130727099003)(261009223027099003)(18002099003)(5023799004)(11063799006)(6133799003);DIR:OUT;SFP:1101;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?s7Dh24tK0VBquOEXMMrJPXAEesRJ/upe36zyz8zWGBj9fYBqWEMLj9yeDv?=
 =?iso-8859-1?Q?5GUNw8zmzv/o1nFO6dp5KSpVZ9sLFPmvREfPd32xwJER0kB2fqwPLkv3is?=
 =?iso-8859-1?Q?yNyJpWKPvNw6cTUSmWArLQ2mios4Jc6RodChceuCBd5iainUETEr4fVCwT?=
 =?iso-8859-1?Q?O3pMZYkBDzePEUw6jbegpnoHUHaXj3hS3jbSm/wX1jlaE8gQc87TSdjaGF?=
 =?iso-8859-1?Q?MtwWfygW44/Wi1S825smqqGLjfr8nUFgvxXf6chqM7w+IvlcWiWUVixXXj?=
 =?iso-8859-1?Q?KV1ob5JQkHm61yI4lOidZDTJB5WCMBg5q+Ayb3R4OfZHvwYcP7cn+RjNxY?=
 =?iso-8859-1?Q?ZexCqLt4kuIhovqoiDBqF24wbhHjiu54s2FBw5mZlnMPS2hh3SAOY/Wy6D?=
 =?iso-8859-1?Q?pODPfZhiaUOfbPSUOJn2aYx3J4twqfUJya7ZnGkz/OPUU3/Rg6srSVFpkx?=
 =?iso-8859-1?Q?5ZxRJ5ilkatVqulTaBJ+B1SREtkAqdhlePzI8UIQ9qFFF6Rh40OpwVnXjg?=
 =?iso-8859-1?Q?AoC6M8hzy0JWgt30xl78BQ8hPmqH1gBdYDBMSUvNmA11K4SphZzCkqqvAy?=
 =?iso-8859-1?Q?ZvPGF75EBjwwNQ+3VzxosOZ/ftqThPtK4hNQyGJtf+/ygp3uJQvJB6hKhW?=
 =?iso-8859-1?Q?ZgzaagUeQDb8m5B1fQDZH/kWCNDR2YfUZMmVW3XcaqFbHWrn1RUaSI7PZM?=
 =?iso-8859-1?Q?zXpWFrGLJPGYNBu7c0ejxpFPAwYnwuWPjz/WOGJyuWT8SbNFDoVoeZ/l68?=
 =?iso-8859-1?Q?0qZtLfMiGv7GM+0YdoZBMbw4QBZnTfKC5KD75TkLc4uk7AdPxwftWOOHuh?=
 =?iso-8859-1?Q?pZhfYeJXefLZKgIRSPrVKI/0jwb0F0Z6L7lZyzGHq5VdHHfE46ypJH36gi?=
 =?iso-8859-1?Q?lXpMkGwv4oG2Wyz63YhCNoaUdGJvxEI6/Pshlark/CuxSMkcMIJBC+izwS?=
 =?iso-8859-1?Q?ONb0C9yGqJ9SPLKf/UzdHYHP+haPinIgPIJ+GkXEz+1ANBjoGpUwXOuaYi?=
 =?iso-8859-1?Q?wCmx9LxFLbyJ95J6ho3hgqCefQ25aLVlUvK5FFAGCBOrhvBWcEQqPf/LoW?=
 =?iso-8859-1?Q?ImY1O06VpvoWZQRQwTgfepgZp9/kWALkCDoTdZ3qfyEWITmjd7pf/b//Pv?=
 =?iso-8859-1?Q?xRu0dGMRQ7IJce6jxmvCYzQgHN2WeTRas9r+/6DBZnJNs/mZoukQRIaaXj?=
 =?iso-8859-1?Q?+Si+oye6yneafOqLgscJPuxgqCEr5M4dbJ+phrmUTs1xkYxcFG8QMXWbiE?=
 =?iso-8859-1?Q?1jxi5KfFHtRehJ+8W+ye+73HtM3oX2zWx5+1aAqYgPz0NRpjjqK4yXtSWd?=
 =?iso-8859-1?Q?nRq7EKqxjzUkld54ikL/U6KqvjuBLywgptWGMn5a42WhoP2zLIbww8joHm?=
 =?iso-8859-1?Q?Fj60cdRqePbygxb4Siv2qq6RyYNd3+/cts9KCuePqgM9uWCwT61jdIXnQ5?=
 =?iso-8859-1?Q?pgFq8K7NbxAQYfKC8Dqo5HplDwEEJi9YNZkoIHGW8o1DKnq/d1BX3KXYrI?=
 =?iso-8859-1?Q?mmQ28vAY3A+Pgvles2sA09rtNwZJySnshG23dZ6f7RYA373K+AiIa95F9Z?=
 =?iso-8859-1?Q?65bxzuQw7QemBQ3pnG9HkLi81qmzMjGtG7MTQRG0nuMa2lzhF9s1pNFKql?=
 =?iso-8859-1?Q?bLyThtVzjSeMSZfodtV5Ds4630/NNTiga1dWyj1/s75irf5WSC/i3pFdfZ?=
 =?iso-8859-1?Q?V5Who7/qhY6irRxiDBmXx/LmE0tkQrSeV65v0KWr4EpkY9crSOEpC/+1mT?=
 =?iso-8859-1?Q?cADtkHvcIC1OIGRTG1XJ1S97UA0cpM4CkaxD4TT0NNZSP04O5FdURdvQga?=
 =?iso-8859-1?Q?ZA8IwAzihg=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: saatchi.fr
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SADPR02MB574770.namprd02.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 8d3ed368-088f-4ee1-0e23-08df4f916013
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 09:56:31.0519
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: d52c9ea1-7c21-47b1-82a3-33a74b1f74b8
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: HLyLG66sSH8UQg+AywAb9/d0Pc51fSCPoapm19h4PC0qOm47pWtTKHVYo4aBpfs9BI7pzBkcFago9yT0a7H5sw7cIaFoy6qZ+RQ0Tu11FOc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR02MB797246

Hello,

Since our NFS server moved from the 6.1 kernel to 6.12, blocking locks
taken by two different NFSv4.2 clients are no longer woken up when the
holder releases them. The waiting client only gets the lock after its
30 s back-off (NFS4_LOCK_MAXTIMEOUT). I reported this to Debian three
weeks ago (https://bugs.debian.org/1153524, in Cc). It still reproduces
with the latest 6.12 stable update, so I am bringing it here.

Versions (server side, Debian kernels)

Last known good:  6.1.0-54-amd64 (bookworm)
First known bad:  6.12.115-1 (trixie)
Still bad:        6.12.116-1, 6.12.118-1
Mainline:         not tested

The clients ran 6.12 for three months before the server upgrade, and
cross-client locking worked during that time. Nothing changed on the
clients when the stalls started, so the regression is on the server.

Setup

- Server: Debian 13, nfs-kernel-server 1:2.8.3-1, export on ext4 over
md RAID1, options sync,wdelay,hide,no_subtree_check,sec=3Dsys,rw,
secure,root_squash,no_all_squash.
- Clients: two Debian 13 hosts, same kernel as the server, mounted with
vers=3D4.2 (local_lock=3Dnone).

Reproducer

client A:               flock -x /mnt/share/testfile sleep 2
client B, 1 s later:    time flock -x -w 60 /mnt/share/testfile true

Results on 6.12.118 (server and clients), 2026-12-01:

A holds, B waits:       30.55 s, then 30.65 s
B holds, A waits:       31.93 s
A holds, A waits:       0.54 s (same client, control)

Server-side traces (6.12.115, same test, kernel tracepoints)

- The blocking LOCK from client B (WRITEW_LT) reaches nfsd, but the
lock is set without FL_SLEEP: posix_lock_inode shows
fl_flags=3DFL_POSIX only. nfsd treats it as non-blocking, returns
NFS4ERR_DENIED and records no blocked lock.
- When client A releases the lock (OP_LOCKU), there is no
nfsd_cb_queue or nfsd_cb_notify_lock event: CB_NOTIFY_LOCK is never
sent.
- The client behaves as designed: it waits for the callback up to the
30 s cap, then retries. Two LOCK attempts in total, at t0 and t0+31 s.

I noticed a recent nfsd series that fixes the FL_SLEEP test in
nfsd4_lock (introduced by 7e64c5bc497c), but for the opposite case,
FL_SLEEP wrongly set on non-blocking locks. This may be the mirror
case; I have not confirmed the root cause.

Impact: any application that serialises on files shared between NFS
clients stalls for 30 s per contended lock. For us it was PHP file
sessions on a two-node web front, which caused gateway timeouts. We
have a workaround in place, but other shared directories are still
exposed.

The affected server is in production, so I cannot easily boot a
mainline kernel on it. I can test patches on the Debian 6.12 kernel,
collect more traces, or try to reproduce on a separate test setup if
that would help.

#regzbot introduced: v6.1..v6.12

Best regards,

Julien Leclerc

Directeur technique
Saatchi&Saatchi

145 rue de Courcelles
75017 Paris
(+33) 6 62 83 71 93

julien.leclerc@saatchi.fr

www.saatchi.fr






------------------------------------------------------------------------
Disclaimer The information in this email and any attachments may contain pr=
oprietary and confidential information that is intended for the addressee(s=
) only. If you are not the intended recipient, you are hereby notified that=
 any disclosure, copying, distribution, retention or use of the contents of=
 this information is prohibited. When addressed to our clients or vendors, =
any information contained in this e-mail or any attachments is subject to t=
he terms and conditions in any governing contract. If you have received thi=
s e-mail in error, please immediately contact the sender and delete the e-m=
ail.
