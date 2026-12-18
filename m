Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591141;
	b=3+bfAz91nUFIUNClF2FQFid2d7IEWS6dmsiNShhED1YBwGqSXVIr3iy3t90bGfOyLxZn
	 hLAGHMP7qB7wM1pXNYej+KXB2Es9wrYwBPBzUbRtiRCrFzKzoLEGimQP1eZ/SmEQTGYfy
	 kmgElz0HPdGxEQ9gAhqtTR+XUUPWJbn8AH2GZZ7YpzmCzWN76VPVc4p+h6heTaw66kGQ/
	 jDSYGz4HuWrmbAsLSUuKG9BlpP9tiKyZvO8SCPZNEM1L6DsRvzKquviSigS6WeaVsGVRj
	 bedy8FX/3wqW+FrV2VMMDRieeLlcIRKlnsEZExLlaBBPo/2dbySi15+T+3DyC4mXqJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591141;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jKolxL5n18n5OETKWMgsv9LMdkoRTed5DiOO48ZFoPs=;
	b=cIZ8IYjMlrDWREfSIwBMvLwF4shYE/1wWC71WjSMhyuhVxLtKoysxErs1V+coZPvi7Su
	 kJKyZrYiMuJvvetUYsr0jEtVx4AUYhCtCKkDbw5yRbmIQ2EhICpvRQGK+5SNarfstu7QI
	 07mxqhKHxJUZi8uWhTpt2nMA0ReAKcqLjTZte8Q6/Q0Rb3TUSdhPwpn8UyTsRvEAhTqGv
	 3dsPGM87qfPsSSrszhSbhdAZI0eRPuhRg3r1ZrsUK1B71XU83/tTC/VXN2MWgXtL8YST6
	 TVgjQVIQKKT37UwJxOTbpSjxqyMP4/WDZHO9ZDs3CJCl9jI3LR6kJ4Css5ziwp5a7+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fe3xji/Z";
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A6BC606A697
	for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 10:52:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A6BC606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fe3xji/Z
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so10743175e9.3
        for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 02:52:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797591140; x=1798195940; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jKolxL5n18n5OETKWMgsv9LMdkoRTed5DiOO48ZFoPs=;
        b=fe3xji/ZwfsCjdHLKOflNrHxKnz9ieiDpxKG9zStTiAgzI8r3jD6RVDQnC+CSGvvLp
         JvAqHywQrOuZwGZJFHFIlfB8uix6RvIxlhsvazsQ1lPTYCg5CdrRP5j/EtY9xSqASu8N
         KBs4kE2Igsp13pUPvUGDHMLUWP6TWxIs409C57frVNQtapVtV1jkpbuRiV6fuFlmr7iu
         EjunZk9WBN7H2nUc3UcHQ1sdfCPfe8T9/BQr4Vd7uhwej39Syjy2jw3eCJ/iQnMQaTtb
         Vr2cLBp+f/vWy0m4LQkz5MZ6Rf22vOE3TsKBvgNXcQlFfmBdlBZIrlDzNhi2sPIJShAF
         grtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591140; x=1798195940;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jKolxL5n18n5OETKWMgsv9LMdkoRTed5DiOO48ZFoPs=;
        b=huRikp35QSseUewxYFO0bePeC3qX/7U5WiiHx4gnYdmdSGLyGXlA2dt1+y2HsbY7zE
         G/DT6DGNCSnsd3bG3nJNpNILuuc6Gv9HQz/tA8gwAEIyz87ho8sUu+phtPbZV/aUGLyj
         iXsxvqXRuvFwKuZ7t92x14wsBGrTzBJlzbE0FUOp8Ma9gmFFbntn7NwAZ7QmrCNGCoHL
         7jtMgohHG5z9ZJ9LNRtFmWOrBtVYgXPazhfDkM+bnuGlNU54tfRhSWqj2Y9SYBBp79pR
         GS89YRP/uhWVJL6lgUmO5V4iaKdadZ6G0CLtL+/RQ635nZJsU24QBce1kTIOFnALSf4I
         tvFw==
X-Gm-Message-State: AB4q+uFBevin70oaF4dVIvyAVeIkh7IDkdWbCt3a52lve6ckVcHxXned
	SXEMdYuOrC7g9X7/LtmnJu+j2p9XrbfE+/hrafXDylByHX16WODf1H4xyXYWrA==
X-Gm-Gg: AZFdTZdlRAI5drec2sfwQ1dRHS7uRLdpmvIavJqGFURj/cVYALHgh76d3DGLvA0CxQ3
	R/61fy/h3IJcAuKaz5CRNhLBhte8XVzkGOlBT+3f1G8N5R/3YK92AApwiqNENxQLFU1Iov1Dpwl
	njkrgmdmZb6zE2eqTfu+INj6vgEtihxvXK5zuHHCwCfLw1LEiyVYUGvL04qitHuUAyyngE0xohR
	M+KKI7GtCGa8v3LJB07GU59ahX528tSbArLNZVWtfaTMMY+gUEJ4SvhbEfSABfPt2hEV9MCz4UD
	Ro28KXuTL56BcOIVZxrxWTptEE4A38nP1ssEaqRLF2fWg8IG+/kaW1mEbN8EtijpF3MBX/IyJNX
	b2ZfWlvuO1yXWUzYXUNsCR7hXqoScoCMprapkio36aVfLyqL3dtmcRxYHp+IftmOeFn1DxzNbUA
	MxogDr/2jpAUI6jyFg7pk4l3GDnfma9HYcBrAoEMU5EyJz0n2TvR6YP6tN4k4VuEclk8yZp9RHO
	laWkovdtQ/JZaoz7IilpUv6+PJI5FtB9XAlJ+8Gfe1e/kB/KQE7A0y2ep3V4pOFiL5K2c83qReC
	4AU2XVI57KmBRDA6iZ7qM+BLxUFJQGm6jTlA9dbesUVDz/HbqY36ZHxcnkHWxK/6Bvngg7cnXQ3
	GkCMK1rUed2ICCdoN3bL43hk=
X-Received: by 2002:a05:600c:34d5:b0:4bd:803c:837 with SMTP id 5b1f17b1804b1-4bd9e0fde4emr86704505e9.17.1797591139780;
        Fri, 18 Dec 2026 02:52:19 -0800 (PST)
Received: from rbta-msk-lt-302690.astralinux.ru ([89.107.11.60])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd030cesm273698625e9.0.2026.12.18.02.52.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:52:19 -0800 (PST)
From: Alexandra Diupina <dyupina99999@gmail.com>
To: linux-nfs@vger.kernel.org
Cc: Alexandra Diupina <dyupina99999@gmail.com>
Subject: [PATCH] nfsdcld: fix sqlite3_stmt leak in sqlite_attach_db
Date: Fri, 18 Dec 2026 13:52:15 +0300
Message-Id: <20261218105215.11031-1-dyupina99999@gmail.com>
X-Mailer: git-send-email 2.30.2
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

Finalize the prepared statement when sqlite3_bind_text() fails to
avoid leaking the sqlite3_stmt handle.

Fixes: c0cdf7764912 ("nfsdcld: add a facility for migrating from older client tracking methods")

Signed-off-by: Alexandra Diupina <dyupina99999@gmail.com>
---
 utils/nfsdcld/sqlite.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/utils/nfsdcld/sqlite.c b/utils/nfsdcld/sqlite.c
index 88636848..ca4894d5 100644
--- a/utils/nfsdcld/sqlite.c
+++ b/utils/nfsdcld/sqlite.c
@@ -671,5 +671,6 @@ sqlite_attach_db(const char *path)
 	if (ret != SQLITE_OK) {
 		xlog(L_ERROR, "%s: bind text failed: %s",
 				__func__, sqlite3_errmsg(dbh));
+		sqlite3_finalize(stmt);
 		return ret;
 	}
-- 
2.30.2

