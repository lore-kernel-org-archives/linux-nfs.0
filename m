Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433673;
	b=vHt/mi5zLGDFPQCRfsPqlB8o+VsEYgNY3I2rBg8w9kfkh+NJcX6br3OqGTLMpyfCEtQe
	 rnd25YZXdZWQ7Tdw0TR1i/AU0MqT1q4tNy3XbNAgoUOozdsK4N7U1vwVHyTRKNiQwBAUp
	 XyM+l4ArBNjfkXTwBC42mGnenpF+Nnfk/upViS4yddVTAwSEYYmZKnRBxjIq5eNG7tZ0G
	 P3BdMGrYPId4kA47erkgsVWiwQbNEnngrYPHdRdtmBvOTV8Vp5DUgTW6hwK4TPB+/DmPt
	 aki2dk8tL3wBetQcdTtQDiFVrgV1YSVHdlEXkjaVud6f3uTBZeBs2cTWszmeiQtWuZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bLBPAi4smT7BI3/kzSXBmQZoBIfEjuofxtIsglqZC2U=;
	b=aABL3qlzy8FNI2gJvL9TqqThKXZNIfM+mqVax8BbiwhhYqBMA/8sh5LO2b1aT51/r0bB
	 MKk/0DQYWcSHQKF7o+o3VnyJLQAJh0VC0VMIczmk2W4sWtIjGWmUj504EoOx8a/gfU9uc
	 KYHcX2AMZFcf/RmY4Bb2pkjZzYUa0frpJWU+DlskcwSUoZi7J6UNfcuKPcNMoSHq5zPYI
	 2jALhFEKtrJ5nRN/U9sUj55EyjBkzxY2QW0SkFu6iS3/exTwSKxcxv5nwFKy8X6UYunse
	 AHkhORZbQ16ZlKr1Z6JBFdNZGA9jaGyvuw6t52IHbauxc74amTSGD9RNIwMHXpmrJEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+AvYgoo;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1622A606A334
	for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 15:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1622A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S+AvYgoo
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-382afece6d8so500147eec.1
        for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 07:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433672; x=1798038472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bLBPAi4smT7BI3/kzSXBmQZoBIfEjuofxtIsglqZC2U=;
        b=S+AvYgooSs7dKuL6emELhm5cEzlyWceo6g4w3TqsR99TXIMIHRFkGtnbvMe1hggmZJ
         UN+6ThRDPdb0yaA2u+RDFq4lke/OSc/ylDTpndrebSkgMQp3PeoTmjKc/CUkW2dqpy7e
         4WwY7qQid9IeULCF0EWXnlzo313KxaYw571EtukFh5wmd2FqKy/R/Ifw6f5vnfJkDYxr
         /to8mfT8mGb5ea/CQrnARTsIRhFFnmc+fGhrd4rlVrhD51jW9BhU0GqurAs8EMgYZGZe
         RT3mbU2GalKnvmVx70NlKmFd/o29Ip9JsHEwgZQ0SWkZcqZiL19kmxQFgEzj5T+50tbN
         Lb+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433672; x=1798038472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bLBPAi4smT7BI3/kzSXBmQZoBIfEjuofxtIsglqZC2U=;
        b=J9P+HfRw/GDz5dixtzfGAeBo9yL5v5MGO3irfQDohe5EvvVKZJvfoT5XVWn2cU+wBV
         NisR/eAYX0uz/5eM25WW+flDujf5T4UTfWf/RXRKZuJH158nkouC45WFj+I6zjZ8x2aL
         lkX7obxnZoxbkyI3tfPOd+Z3CrVQPu0sElQbNipa/tX1+Wa/6yU03nR2pl4kJ99rK6aj
         XmvJV+ZVDEuH7JkHjsdAEng9LmcQIuFqMu0im3tZqvmMPh7wyNFB29SpF0ny7Hf3lhFv
         owkl9O4CsXt1WvkgGBriG7PhKZuj8Cuya5JB4wwG9Z4098DsVbHz9kjijQmrS7tnzWIZ
         elHQ==
X-Forwarded-Encrypted: i=1; AL+hErHDTDg2kJR+4rjcxRSdWUmjAGNq8DVCiwjMcuoDZHk3nyiLB6m5at4yJkQPFUHdpid1b3riZzPFkP4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKHJmsgwVgCVs0W0Gx3KZFiWxW1hL5im6keU+OUBJgINjzjODF
	HFDYAMCmEaSmyWUx32g+ig/nu8zLK12oIgbsWZkhHKhWvHfzq0Yfm48m
X-Gm-Gg: AZFdTZegslUezFJWpCdhrs4DelgiCEAchZ5BpLjy9KW4mqGY1F+sFnCwauC3fNXfZ20
	EmWS9WqX9RBl2FkaXof9S61AWmRkUmaDO00F3Y9j0Kkbv4QpPaK8vjmbUtVBRXmYj2iCrL9uch8
	Gzo77qv19rGOdU1/kAiRFqwLNxn2yvZ7JSlHouQs4zy5EPeJjIZ56k+Jo+3i4AOFXxDRZ/8t502
	AqcUiLO8KFXY6dpxJR7UIa3eL8oA8IpEmR3X19vsk/VnJVkDBTNprAGNeH+eWfepoEYC3pK4C6n
	+hyUj81oSLhMIWxkl2Ei1/V0TXZFQAdvOYsoNrsBtlg2MiBlvgqkeb8r6WFclEo94/sIbgW1799
	lYGqhMhGwHDYi2ZRakDzAjg6OD/N7vbbuGUncsayPpUM4jshimAtTBYCsh8jdYhhNVZNhCM1OMZ
	GUCPeXDslBWXVprQl9U69d1EJW1E6BIi3inFxlFRuR3fGgX8rP+ZW/wzdz2wBQOAMjdONC1t9l0
	mJEjXatq40H9Si4tgZZEMpGNzk2veLgg8nn8YJ5zRCCT4Oy2kyOtiHZPnIpEOIQMztjYqSBI8NG
	iQsZp8elcI8x5g3vFqfEPZHMWOTXfEhX+iIBT6UBJ+UQgIEXZj36pjFBkWhamm48N/5DKhrgb3n
	ajX4l3M+m0JqTjLGLSadkIY33LpqIj0MyHRWJTuV+TmCBEqtqiE327j5UJIw=
X-Received: by 2002:a05:7300:f68d:b0:38a:4b1b:19e with SMTP id 5a478bee46e88-38a542fd011mr4015249eec.24.1797433672254;
        Wed, 16 Dec 2026 07:07:52 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm273477eec.23.2026.12.16.07.07.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:07:51 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	neil@brown.name,
	okorniev@redhat.com,
	dai.ngo@oracle.com,
	tom@talpey.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mjguzik@gmail.com,
	zhaogongyi@bytedance.com,
	hi@tychen.cc,
	linux-fsdevel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v6 09/10] filelock: enlarge the shared delegation bloom filters
Date: Wed, 16 Dec 2026 15:07:29 +0000
Message-ID: <20261216150730.96063-10-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216150730.96063-1-dennylin0707@gmail.com>
References: <20261216150730.96063-1-dennylin0707@gmail.com>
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

The filters now receive recalls from F_SETDELEG as well as nfsd. With
256 bits per filter, unrelated inodes can be refused after a modest
number of recalls.

Grow each filter to 1024 bits and use three 10-bit slices of the 32-bit
hash as indices. This raises the two filters' combined size from
64 to 256 bytes without increasing the number of bit probes per lookup.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/fs/locks.c b/fs/locks.c
index 1e7795a430d4..16c387fc9adc 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1500,8 +1500,8 @@ static int posix_lock_inode_wait(struct inode *inode, struct file_lock *fl)
  * unless both are empty of course.  This results in delegations for a
  * given filehandle being blocked for between 30 and 60 seconds.
  *
- * Each filter is 256 bits.  We hash the filehandle to 32bit and use the
- * low 3 bytes as hash-table indices.
+ * Each filter is 1024 bits.  We hash the filehandle to 32bit and use the
+ * low 30 bits, 10 at a time, as hash-table indices.
  *
  * 'blocked_delegations_lock', which is always taken in block_delegations(),
  * is used to manage concurrent access.  Testing does not need the lock
@@ -1512,7 +1512,7 @@ static struct bloom_pair {
 	int	entries, old_entries;
 	time64_t swap_time;
 	int	new; /* index into 'set' */
-	DECLARE_BITMAP(set[2], 256);
+	DECLARE_BITMAP(set[2], 1024);
 } blocked_delegations;
 
 static void age_blocked_delegations(struct bloom_pair *bd)
@@ -1575,14 +1575,14 @@ static bool delegation_hash_blocked(u32 hash)
 		age_blocked_delegations(bd);
 		spin_unlock(&blocked_delegations_lock);
 	}
-	if (test_bit(hash&255, bd->set[0]) &&
-	    test_bit((hash>>8)&255, bd->set[0]) &&
-	    test_bit((hash>>16)&255, bd->set[0]))
+	if (test_bit(hash & 1023, bd->set[0]) &&
+	    test_bit((hash >> 10) & 1023, bd->set[0]) &&
+	    test_bit((hash >> 20) & 1023, bd->set[0]))
 		return true;
 
-	if (test_bit(hash&255, bd->set[1]) &&
-	    test_bit((hash>>8)&255, bd->set[1]) &&
-	    test_bit((hash>>16)&255, bd->set[1]))
+	if (test_bit(hash & 1023, bd->set[1]) &&
+	    test_bit((hash >> 10) & 1023, bd->set[1]) &&
+	    test_bit((hash >> 20) & 1023, bd->set[1]))
 		return true;
 
 	return false;
@@ -1621,9 +1621,9 @@ void block_delegations(u32 hash)
 
 	spin_lock(&blocked_delegations_lock);
 	age_blocked_delegations(bd);
-	__set_bit(hash&255, bd->set[bd->new]);
-	__set_bit((hash>>8)&255, bd->set[bd->new]);
-	__set_bit((hash>>16)&255, bd->set[bd->new]);
+	__set_bit(hash & 1023, bd->set[bd->new]);
+	__set_bit((hash >> 10) & 1023, bd->set[bd->new]);
+	__set_bit((hash >> 20) & 1023, bd->set[bd->new]);
 	if (bd->entries == 0)
 		bd->swap_time = ktime_get_seconds();
 	bd->entries += 1;
-- 
2.43.0

