Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796563760;
	b=yfVm3EGfAWXErNhGtzhsNsTETpUq2AUqjRwiTQIpVEAoB1N6xxX5H9QNSYokLyB/O3hV
	 rj1d7VBXALr/V+YEIjcQqc2zydVM3nR4RZH9ZXUhG/Sr+p74c0vcAbEzZTeT0q7ieHqhk
	 YLAyZ27x2WmnOR6YftjozvA7lVRAd4f8sFsXz0Shy0RfVdAgFKdqOj0vuHU1l1or4UH1I
	 Ka8KCkxOXO1wXfK3nSKystDMZnmXqZNBObp5wPtdyBEezZeL/bzhNKG4jinhV6xYtER4R
	 RsoyUfnTzS4XuigSuCrxHiyChfr5lEZRqwV5yCGBnLvHA5w7ucbEL3qojfjbIqcl7dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796563760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=l40NtpyfLjdw6hYUwFHjFU0jWlHonDYIaQNZYhrrdJw=;
	b=uk4kbbQvSjbOY13HJX8pfSd+8RcSdHciSZ9Y7svaSvRma66VDxCabQuK4g00UH3vIks1
	 NOGAccMA9MwXJX/oUbNI8cLZNzrwr4cWcp/boDk6a6cEPziwJxfd7VYwse2jGd2PZZpJp
	 fHAxc1lg2AnpDHbODgG9nuzakL4i3VP4Z+Gnfkpb3rHH8cRKkmeGVcv1MyiRO/IPylLVe
	 oe2pGaBN9OaRkHLyIQvdoESu9Et2nBXQymabCfpT/zsbD2KSLTJBu2KWTB8+XCKSjhUce
	 4vQ2bxZGulfgNldebuL+nK1PiiNV4OrUjMmWIpWFSPyH9zLcBIdRztXDnaQwgL55Uvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zt7+DZ6v;
	arc=none smtp.remote-ip=209.85.210.177
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33CB8606A31F
	for <linux-nfs@vger.kernel.org>; Sun,  6 Dec 2026 13:29:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33CB8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zt7+DZ6v
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b2382bf051so1196897b3a.3
        for <linux-nfs@vger.kernel.org>; Sun, 06 Dec 2026 05:29:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796563759; x=1797168559; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=l40NtpyfLjdw6hYUwFHjFU0jWlHonDYIaQNZYhrrdJw=;
        b=zt7+DZ6vjRqPs3BwPazZrDJj4q7EO/Ju0K6cRorPta1+Bq4jcL1n1p2dQFeO+5OVnN
         g7Svnm2GyC01pBRl4Bn9dXCljAudszRJF6l0ww/mhjgBrcniiyYYUVo+hMLuzZtyvZRM
         QniOYri5Mb6dHIXcuSROWYDudM5dW/hQFi6YGDI56fhNTd0GDPOf0HG10YD+d23LY03j
         4dfpfr4IfCcu0xxlqe+/lvCS/EwQsm2r0GD5zSykVBuB6R+hpy+841DiSKmRlyzn98rq
         tSCoX2w738rM3Fne9QSklYDn5RciIvGFN4a40W6s/oHWf9SK/Ly9YHF4SeWTUrbXtp8e
         hIHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796563759; x=1797168559;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=l40NtpyfLjdw6hYUwFHjFU0jWlHonDYIaQNZYhrrdJw=;
        b=wlvzIBy7INetJQwE2cvZWuy/J5nPSwjqJNGlFFn5X0DB7jewHpBKodtUFD8il8BZJ7
         7bVN/xTtCv4TAYAFOhMZsaFyhm3nHmzla9RRYLthtQt32tqZqp0qNBElsU/KWHE4hmnQ
         /S9C9FqmjLsY+c/RHVfaaC4CGoKjypMhrfSq6AVEIwRjS6f5zs3d2fuedN4jVanK+MzA
         51JcUcF3xbtO3ND0yBBcqRmtcgoElM8dlrljr/iR24Hz3gxbYSNxAVEQA0nhMg2KJqpr
         rShQZOGejmx9Yo5VrAxwD++IdNz8fdHVn/Fh/28SWBk+OZBAijM23ZVc2AyUXf/OJZKJ
         MY0g==
X-Gm-Message-State: AB4q+uGcz4tzWS0yqKjz7QxLsm5kO8j8v5SzdP24cYPFVSVt1ZfnuB1p
	DQcPacNBh1856iqlt3e7ZMyShwa6ZaLgYahYkq0X26zSPBLgD9rTOXx4
X-Gm-Gg: AZFdTZe/H01+GBZAAo+WFxsQef4/fSd/dKl1RgHSO1gFVJ8ZIJk4qo0Au46L4N8M8/r
	97kd5mqx9nPsgrVL8J9K9Tez4vwvvSiWgc1Yb2REhUh/xNB6GiG5lyWFSpnoUztC1hQRuiUejVu
	ZdtWkp5ZPcyQDbR4tiAK8sNdEigVf8LzDZgRy68seS1Df2aJlKW3UUfdBK/7ZWY0FekioYZNFBA
	VfDK+cyyfjBVyqZMASvi40scpuDssWBXGwSgnuad0AHkOBRLJ+bD5DM+aUjpsyT1idX2Ltiem7H
	ayZYaeW8449zJlmSWj1uHSqNLaT/btDr9BnEi3fWC4jtPUOR082C2vgNNkEop89s0/SxduGVfiv
	ZVjj+FDs+4s2HftO3VLWwkCDce6pjqoZFFspxe4avvsMFksXkhRc4J91WNy13xRJ9LK07NfHba6
	tXOLSQ/goQBTOxkcSZxre59KXTNs9IM4zQIWEXkxkA1WM01SrIqv2NrDmFQq0OJYihNMRZDPzU3
	Ec9E+RPj/qvBy7uT46223jQMFJV4QB9DRibAGrV1p2roOIUEVCGdbUlzG+zicefL/UTtk6Kcjxe
	pwNH7DJlQC5MB7ZAk9QY+zfyJGXcP47Ld+mHaxl6WhlNmH8bwaPG0yVYEDOno60PeTKbtWa0h2k
	=
X-Received: by 2002:a17:90b:5848:b0:3b3:ab75:c94f with SMTP id 98e67ed59e1d1-3b5e060703bmr6669361a91.31.1796563759489;
        Sun, 06 Dec 2026 05:29:19 -0800 (PST)
Received: from localhost.localdomain ([183.96.27.178])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d5e934sm18079219a91.10.2026.12.06.05.29.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 05:29:19 -0800 (PST)
From: Seunghun Shin <18shshin@gmail.com>
To: calum.mackay@oracle.com
Cc: linux-nfs@vger.kernel.org,
	Seunghun Shin <18shshin@gmail.com>
Subject: [PATCH 0/3] 4.1 server tests: old stateid seqid after an OPEN upgrade
Date: Sun,  6 Dec 2026 22:29:13 +0900
Message-ID: <20261206132916.45047-1-18shshin@gmail.com>
X-Mailer: git-send-email 2.55.0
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

NFSv4.1 has no tests for a CLOSE, OPEN_DOWNGRADE or LOCKU that
presents an outdated stateid seqid; 4.0 has CLOSE5, OPDG7 and LKU7.
RFC 8881 section 8.2.2 requires NFS4ERR_OLD_STATEID here, and names
the case where a client closes a file without knowing that a parallel
OPEN upgraded it. Servers that accept the old seqid destroy an open
the client has just been given, and the Linux client then stalls in
open(2).

Add OPEN32 (CLOSE), OPEN33 (OPEN_DOWNGRADE) and LKU1 (LOCKU). Each
checks that the request fails with NFS4ERR_OLD_STATEID and that the
open or lock stateid is still usable afterwards.

Tested against the Linux NFS server (Ubuntu, kernel 7.0.0-38-generic):
all three pass, repeatedly. (One run of LKU1 in a batch right after the
test tree was created failed once; I could not reproduce it in nine
further runs and did not capture the message.)
Against dCache nfs4j master (c231be58) OPEN32 and OPEN33 pass, and
LKU1 fails with "NFS4ERR_OLD_STATEID, instead got NFS4_OK", which
matches a missing check there.

Seunghun Shin (3):
  4.1 server tests: add CLOSE test with an old stateid seqid after OPEN
    upgrade
  4.1 server tests: add OPEN_DOWNGRADE test with an old stateid seqid
    after OPEN upgrade
  4.1 server tests: add LOCKU test with an old lock stateid seqid

 nfs4.1/server41tests/__init__.py |  1 +
 nfs4.1/server41tests/st_locku.py | 49 ++++++++++++++++++++++++++++
 nfs4.1/server41tests/st_open.py  | 55 ++++++++++++++++++++++++++++++++
 3 files changed, 105 insertions(+)
 create mode 100644 nfs4.1/server41tests/st_locku.py

-- 
2.55.0

