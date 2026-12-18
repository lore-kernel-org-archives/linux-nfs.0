Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591123;
	b=ucuB2U7OSu1R4ziWbaoFhGrLaTFgeyWvKfS4Dpq6DQ2lsYcpDzla9NtMBZVbCCFYXjsl
	 ni9uc+QRpKfZg14YpPGHO7Odmn8smlDVJ8ldW503bVL+NjPqBZE6aR47FzbClL6G7f/Xp
	 BsqXo3h2smtLUzuvU90ULjEluUm44xeLoxmR1dGb9w3g1Fkgb7tPyl9Sv4Zs4V0PV8mZW
	 Vt9Hp33iiCdSL+jQC/EfnPYvsZlwN03gMb5p2UN1Kl2iVxn9fHVqP/Z9O1vEtGnMXoJBO
	 rj6AeTiEK/IQOjQ7uxwL8T/DAX0aUsLcZZfSURkYIVdozPOahrKlh3Xh0ddpFNCc9mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=TRR3/+ksdkHmDHBruoxHpP392DJH3o0sKV/AvxrJxgM=;
	b=TB72NdmD/xOj6jssEtgBN1pr+0em0EQzRqu3KDKS8tyTGp0w7QwsWnBTJpFh9MlVMV2O
	 dilP0eZqn2VrOdK48OrdyzCR+7yY3QXlx7FUuC6uJKxy314ZxLr2xoORStSbocL5WbXkS
	 8loCvUUCXxbb+aTIJqLrZKkO6lYxeQvIxa3XmO9sPCEFuVpoUXx/6XnHF+Ed7zGOb27bL
	 RnxKBCv5hCuwMxnbR4ubTzVQ5R/azGiep8oonN4VeZgC/f5pG09SBlbHlhZ38R+8a+iaO
	 7g1XrM020vWNsrV35o1o0YOl3Tu33FHm9WkuVO27MmxWj+wbYifgP73YQNhNxM7ogSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w9w16ooj;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2834B606A334
	for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 10:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2834B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w9w16ooj
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ebf0a48c3aso1039290f8f.0
        for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 02:52:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797591121; x=1798195921; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TRR3/+ksdkHmDHBruoxHpP392DJH3o0sKV/AvxrJxgM=;
        b=w9w16oojt2eSEowWKFSlmljlVmu1UgP9scqY7NNVM1eWzQTs3twaw3yzEhGUclL6Wh
         wQAdoRAjMGXQs4weWU2Oo3+M9VF7ZaY5wneM+ChRWnCRrljbULQoXiwC+f6SmmfEkE58
         F8/EF0Wc36xYJOais0RKnEB7LHUGeyi00AXDshIXyrhQ4yWX3KdvyEitzDi+h6InD+w6
         h2NV6aM5VX4XWzBWTi7/wIbDdX32dd0YrO5UnMkgpUxqXYjZ3pnuu8zyehMqkSAMhX4v
         QIwQxb9aBwxEQNznEVtlp/GSZ6xQ3i6XsQSR0VwHfeiJYP4ZrDA8xKPZCdH+hnxCZ4wW
         73KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591121; x=1798195921;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TRR3/+ksdkHmDHBruoxHpP392DJH3o0sKV/AvxrJxgM=;
        b=JP7jSN4H98pdMP5e0lBqw4GKgMzC6lghaXsKZKJQbP/8vb60qqYLzddLQk1uJ1ZxlS
         GnL5g5j/dVVx0QtluCMXc/CyvJs+NJ2hMfQDboSuykN+4sver6sz1bkDDLm+8Jk0nZY/
         C3XmXvW82W6JgDxqUOF2HYFjic5fqbk7Y/G8NZgb3uWSmWLyFBpBzVODEj2pjYnI8iNQ
         MiZLcEM2AxuU2eAaRVm0VnPyBVno7GI56RPV0NvPXUwF+HImNkDebSV/C2nrEaJxvi1e
         2qzwi2ef5uAolwG39Ftju/3N6EM0HBZnG+kL8PFbOI67seWCe/OtZP1O1kGD44qVTfFG
         DNKA==
X-Gm-Message-State: AB4q+uHwlDkxPlSnc50FE1+UfxBUKX5ghK050Gt/hgrEXyZP+j3U1VlL
	pxlzcTu9oO1zEBnH9z6oWW47ld5J0HYB7RGgP0/mZ8oa5rNOLzWZfvrZPyiX6A==
X-Gm-Gg: AZFdTZetAEebmNdpY/NkIVP+qwkmBOy69gRc2H7tTn3BORkQVHjXZQxeI/n5id5Ru5G
	7qJ6YI7rp0yVkYViw41KS/LEO5Y5Bqew1qvYiLTWEdfItJNBlDMZdjucmHJfFZTqdmHGAmLgzEf
	Ygb7l1+GeTafJ6g3Mnku/5aH6W/PvTE2i6sjwRO3G+qRuO8rOy+LpNZO2cP9W9+u2zEhd9Bg6X1
	QN+VTDLABCBRaRXTcIuwLy0za+ctVEyL325xRecQDMmbHU6JjYXyVN67v5/iSNwWlapEaO+4RpM
	+tWvYgTxxoy7EB7iEl+a+RgJ6nPhDwLvz0zLIegELreStFJHTVu+aRCJ/ZO1Ef1N3KCsy5h+EX9
	tz2m9mMZVqlK9LU5Ug3Q66Hhikk2EXDrZznbkNwiL5l6lMONiLc+5fmP9TlHzL64m2VeuO0FVXy
	2hdcq11wV/w0TsfYOVhRGEQYyG621BqE85m4UgoYVxkfb5cAK06J0TEVGndCh1QXQgHv6FwmsFE
	eEyYEnM7fEXsUTb9AT6gx0Oo/PtKrTJpMg6j8zGhXYreqJdbdjAdPjRKW1QeY5DukzfgbXXqQ4H
	lezXfAf3IxHgctO2XFHUHBovBXkvktm0SuSu6xtHit4ifXFNWB2Wpg+xlVxGXuWjjDOS6sL1xy3
	Ydw==
X-Received: by 2002:a05:6000:4a17:b0:4e5:b38:b72e with SMTP id ffacd0b85a97d-4ec1dc6aa40mr8454708f8f.52.1797591121341;
        Fri, 18 Dec 2026 02:52:01 -0800 (PST)
Received: from rbta-msk-lt-302690.astralinux.ru ([89.107.11.60])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm10677697f8f.55.2026.12.18.02.52.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:52:00 -0800 (PST)
From: Alexandra Diupina <dyupina99999@gmail.com>
To: linux-nfs@vger.kernel.org
Cc: Alexandra Diupina <dyupina99999@gmail.com>
Subject: [PATCH] nfsdcltrack: fix sqlite3_stmt leaks in sqlite_query_reclaiming
Date: Fri, 18 Dec 2026 13:51:42 +0300
Message-Id: <20261218105142.10878-1-dyupina99999@gmail.com>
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

Finalize the prepared statement when sqlite3_bind_int64() or
sqlite3_step() fails to avoid leaking the sqlite3_stmt handle.

Fixes: c41a3d0a17ba ("nfsdcltrack: fetch NFSDCLTRACK_GRACE_START out of environment")

Signed-off-by: Alexandra Diupina <dyupina99999@gmail.com>
---
 utils/nfsdcltrack/sqlite.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/utils/nfsdcltrack/sqlite.c b/utils/nfsdcltrack/sqlite.c
index cf0c6a45..d13230c4 100644
--- a/utils/nfsdcltrack/sqlite.c
+++ b/utils/nfsdcltrack/sqlite.c
@@ -586,5 +586,6 @@ sqlite_query_reclaiming(const time_t grace_start)
 	if (ret != SQLITE_OK) {
 		xlog(L_ERROR, "%s: bind int64 failed: %s",
 				__func__, sqlite3_errmsg(dbh));
+		sqlite3_finalize(stmt);
 		return ret;
 	}
@@ -593,5 +594,6 @@ sqlite_query_reclaiming(const time_t grace_start)
 	if (ret != SQLITE_ROW) {
 		xlog(L_ERROR, "%s: unexpected return code from select: %s",
 				__func__, sqlite3_errmsg(dbh));
+		sqlite3_finalize(stmt);
 		return ret;
 	}
-- 
2.30.2

