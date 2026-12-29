Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562010;
	b=BDniyF34CzlByO2950J0ezMR3PeyfmN3/a/2T4avRgdWTAg0+8Uk0jDm3QyFr0pHRwcz
	 BXeyj4PG7mTdHvQNp8lpt9/bS8K79Jd8NPYEo5eJfIWOLsIF36Z/B8xSfqTkU4uT8X0ap
	 Hq5m/b7wW5KgWzA1fpKSvfPekIba9DnppA4QL2iuWp7lS29bBH96Cfi8po0FFZmYHF+Cw
	 cAK6pv9qkJxgUb0sWEf+U5SL7VhG48yqtzNFZ5rHbqSDXFho6ZAL98n2yT9FonuoGeasv
	 JkkflsfM3ZW6px4T3bjWklnqTxc0oiCetqP28+Axyujv99Hb5+Evh4Rj55CA9GO2l4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562010;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0KUANGnG37jlegggqu+BbvfPpe3Z8Go0/skkfC4PSFE=;
	b=wPl7rjwupQBhyN/7JNxdC7jX8sPt/SkaaUcNPL9CYVtNCHZTJndvGuIBtUVsIyW8ujoz
	 71iH7on8g+cPeOnmfXIaSv09r74DpnxwwV9Y3nebGCbi14O4hNoXdChYyIUovgmJKlGPz
	 keRYnzSuDlvT9ZKZJ5IF08ayvXjLIeH+2dQ3c5NlaoqK2TVkVDjGlKMk1/ExMUQfd7561
	 fr5orn/e5e685N6ziGE6kHb6haGW6LbDsFQLWP0Dc3TONqfn96eiWR8bERkugHrFYxvQK
	 UFSnXPWHfOyazl5kn3G/04z6IPuhSamoKTePXmYWBdbg7xTghE2gbZGGYB/b7VaYYKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KcZm4Dz8;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0949D606A689
	for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 16:33:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0949D606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KcZm4Dz8
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3bb719a2acdso3926665a91.1
        for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 08:33:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798562009; x=1799166809; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0KUANGnG37jlegggqu+BbvfPpe3Z8Go0/skkfC4PSFE=;
        b=KcZm4Dz8fFnNlFvD12f/65cHk0mYK/D++G158i3qoPUGg2pEi2jcBcUmNQ1ZTsERnz
         MjWuwrzQlQYizG/IrH+wY+WG1xq0yzJKPBtLVcEqARUU4tx5DuuKudqrwIz+0klJTyM9
         vTD6glDH6Ch+7ad83j5PmoWYyQR3veZDg5UStv8I2trZBzM7G4TVLWSzmApjfC5mK8I+
         WU5a+w17il7AFVcX7kntGk2Kh0hhs8E2PWN3d6LGE5o5UxK/sw0L53isSAPPmsJxxmJI
         sdHcbSBQu5S/RWTb4oWstHMEnOwome8LcFe5bChjSr4wvqnGjvXLRVaPEkBiq9SJkdXS
         OKoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798562009; x=1799166809;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0KUANGnG37jlegggqu+BbvfPpe3Z8Go0/skkfC4PSFE=;
        b=z4Ss3N7LIz9E64Xq1tsokuAStVzMKPokkFk7gBf/HwyCE8+zG8K1GtGkQkSqGIfQst
         0V+mc424NJLnjXuO/TyiCRWxqpKWkkQPd7p9xhnm8h0/2C5rSboPSHjNYnUYIF2zUqCK
         cmCeu7SR6OLpmn5FOr4CeoQPUvlPsxpIDnSwO/OS83P33CNQeBuhVluQZXFl8jvmo5DL
         WPPXnfd+E2BC9m4/a0ap8xQfptLDy2VgkgGYc1mnOHuXmeIIjbKca/GhtydDo8gnQ+wf
         r333fJy6AD7Yu/Sn/DzRN85c7e5Hi4Igr8E1Few/gdg3BJW+njUkpUPpWbDMN349mUe3
         oNjw==
X-Gm-Message-State: AB4q+uH+29y8koJ9HYtzsd4LDRfzPN+uyUtUH+XDHm33BF6VvS1cXDiO
	Njh1+ovp+ypi49KhsxSFRWDL5/gX54PziFO2/ny29b/ziClQtX3M8pcE6pBhn2K2
X-Gm-Gg: AZFdTZfw1+9wI6EfmMt3wp8lodwpQX7hUQ1UCkz0EPFA5gFtdL2GrFxK9b6ahv9bRQw
	/cVfinqsy53kcrNQIsfP5+f9dlm4LYbEDMGrk7G+g7dwpnobWOnUBlusPoB9dqemPRUocFd68OM
	jJ0GCJr8YU7ZHKSsJS4QZHNyFEUX+9ncgfCitoPYezXwF/9Y2K8fXW8aHuAPNY7swKDL4PhFPkh
	0U+OWJbhLV0YmnxmqErl7WjAWK0L07Hbc3GSopD3MRE6wdN/+zvmUFvvJlWtJhndSU1hRylXpqT
	/2t66jIVYU/olQz41cwwVKkseN2eYJcGhkdhIX3k2g0eHcko3wFNx5vUY3Zhybq4lgRHMWbm+sE
	gaUwB/TPsdEBvSeMzgy4Rp0rPl+kPan39gvoR+HLocKbotfEhnSp2NGNdQQGVJRkFM39K2NIYnW
	RB2XLPtvDLZZL5Yuekcz51JuQ3EE7On3CKbtdEF40kLFIGvm2RdlhW0pRdmwbkO0OPA46Xda0N2
	gPF+2QT39BYAqTZBvhqeoPJjJAxhZJlCKar287xAEamB2YSxb4eNfhGKW4BtyJkgKWOVWfvCklc
	TBG9RWIf+0xbiV0gJO0bqODH0wS1jMjXXSEE5zS+xcOka/17TBhRp7dYSunMkPbYcOBrLTO1hmq
	Fdc+UewjLgkfcutWxxfCZ+lEMVRJtykKwxcIZCejMg7vcB4ccBzLochEy6cOQo0Z+BPbql5byLt
	A=
X-Received: by 2002:a17:90a:d888:b0:3bc:8da:925a with SMTP id 98e67ed59e1d1-3bc08daac49mr14230412a91.12.1798562009224;
        Tue, 29 Dec 2026 08:33:29 -0800 (PST)
Received: from fedora (n49-177-87-40.rdl1.qld.optusnet.com.au. [49.177.87.40])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm5184322a91.7.2026.12.29.08.33.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:33:28 -0800 (PST)
From: Ronnie Sahlberg <ronniesahlberg@gmail.com>
To: linux-nfs@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	selinux@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 12/14] NFS: Don't turn revalidation errors into ESTALE in nfs_weak_revalidate()
Date: Wed, 30 Dec 2026 02:32:20 +1000
Message-ID: <20261229163222.2650404-13-ronniesahlberg@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
References: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

nfs_weak_revalidate() returns 0, "invalid", for any error, which the VFS
turns into -ESTALE. If revalidating the root of a mount fails with
-EACCES or -EIO, opening it fails with "Stale file handle".

Return the error instead, except for -ESTALE and -ENOENT, which do mean
that the inode is gone.

Fixes: ecf3d1f1aa74 ("vfs: kill FS_REVAL_DOT by adding a d_weak_revalidate dentry op")
Signed-off-by: Ronnie Sahlberg <ronniesahlberg@gmail.com>
---
 fs/nfs/dir.c | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/fs/nfs/dir.c b/fs/nfs/dir.c
index 34d720c06e3c..3c0370791e42 100644
--- a/fs/nfs/dir.c
+++ b/fs/nfs/dir.c
@@ -1908,7 +1908,16 @@ static int nfs_weak_revalidate(struct dentry *dentry, unsigned int flags)
 	error = nfs_lookup_verify_inode(inode, flags);
 	dfprintk(LOOKUPCACHE, "NFS: %s: inode %llu is %s\n",
 			__func__, inode->i_ino, error ? "invalid" : "valid");
-	return !error;
+	switch (error) {
+	case 0:
+		return 1;
+	case -ESTALE:
+	case -ENOENT:
+		return 0;
+	default:
+		/* Not shown to be stale, e.g. -EACCES: the VFS would turn 0 into -ESTALE */
+		return error;
+	}
 }
 
 /*
-- 
2.56.0

