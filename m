Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798477188;
	b=NcFmJHR6nauEbvWaoOyUS+BU5Jmn6Pnqb2/VC+QXcasM9MEYeT/bdNz16qMYYoradDdn
	 RU0Dg5+6goC6tAPSzHkuq0CiSi+JfsOKihJ9FOtAco+onhZu7xnEeqRaQAKUAA84qpswP
	 C97msf2bRBwe65xtPBpgy9Oi5Jv2GDumtg9pwoSMFCEq9/jQPbi519TZwL1OrLlcRqraS
	 VgbSreCd/tC0kp6DD0vxski8uxl6NZkSWkGC26ChSJZf9z9Q8ifLNQ81vSiFae2KXtpLN
	 lTwFSzlMaOC6y7e7T6MPu0C9vjBo4A9XhytlVbVqdLQ3sJoPVLks2YIdhUzOaACkkDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798477188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:Received:Received:Received:Received:
	 From:X-Google-Nh-Sender:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=qQExa8GzO7HFazTHijuAhAPnAlnN2hupFstrYleFxPU=;
	b=mKX/ZcuM2ip2ipi/rm30W+Ejs9WCNds7bNG0Xn7Y4MeJNvANa8K8dRY1jbPsLnWjnFyS
	 skMh66QJQb9vskfmGeE3Q9Psilz0TcHGDTJ7OI8FeQmf4eazS09picEZTWprcDmUULtDH
	 kYBffQryhR/LcAa6WzbhoGHWhtBJkmaXy+8M0WXNDvdumOik9K2H1fqEJahEJhr4mFoHI
	 a2jMggz1WXrMVOFE0orRw7OpEER1/SjYfwpstSPvEIxThLOFq2n9MA56YZgJU/Vbvr3wk
	 TYHDevFkOv9uNLKk9XrnmFPfiBKqaLa0oc1fLdDhRo3U8em+uMVVzDGnd9MdZEZwXDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IckgOinf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0C12606A335
	for <linux-nfs@vger.kernel.org>; Mon, 28 Dec 2026 16:59:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0C12606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IckgOinf
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94b0361b7cfso535055985a.3
        for <linux-nfs@vger.kernel.org>; Mon, 28 Dec 2026 08:59:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798477187; cv=none;
        d=google.com; s=arc-20260327;
        b=XDNIPAUfqY9Ihldbp1dpyF8FBqnA8FxtVpPV5MbO57tRyeFszCPu/+7N4xTnOO32Wq
         AGkkWaIPO4Y9V7s8DY1a9U8Nl4J+vNXaQ+/Ew66bYCeFsHvVAFWHs5PzwMRF4frqyfR6
         ocZvlXkrV7xEEzPkP8FVtkssXiUgIA58MGHFsqCD5NJ2C5Cy6pVfbttab3Tfy98wv8/Z
         td//LFR95uaC2U5rYujUc1cK/XE+DiU5sxogtDzNxzavQI/Kpy1imWeRXSI6Gv8OHAk/
         5fYcXcYEFCwEyxClpWqQcvZejtZvGDXPF+XC0FTazlq2mw6X5aTBGLXr9H7F4cDjhtcB
         uIbg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=qQExa8GzO7HFazTHijuAhAPnAlnN2hupFstrYleFxPU=;
        fh=bFx8oyTTt//N+YiVjZyeshcmDumyQFXIMLoE4S9h1wI=;
        b=cDN6fSJLxNFcjBreNGaVu1j8tlTrG/nFAQ+9fd0uUocST7vYi2wLJAEj3NQb3g8/0X
         iAmqqZpdtiZyvBy79sKTmNi8l7B0tMlo2zJR9tGfPSPEeR3Kw54lT/6AZs9AszZV5Thn
         rt5/rdSrOuJs4pBLnnJPbA7pFAYiNJfuVrQmrLhQHSG1aM+m0RTpiTqEGVgtLdJwZ4yq
         zfTsQc2DPFYU8L7fEop2bESdHjgP06KaaOpTIjwgWh1EcaGchiRvH76pIkSfMuaSIck6
         1LqevXdp3c+uC1FjqXWaVeaL9x9H80iQY7rCyGgMUpmGP0p/SV1thZicOgogeGrD3L2N
         yqww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798477187; x=1799081987; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qQExa8GzO7HFazTHijuAhAPnAlnN2hupFstrYleFxPU=;
        b=IckgOinfnVXP46XiBC9z7JPNP8m/lHpYCyqZtyA+GcmnA5o+CwpsEX03HFab/5f/kG
         5OuOuWOehasCDT5nJkwpvITgTFBQN4iCtKKBvzCVuMVEJ8ujNaPLmycQtymhk/BgjXzQ
         CrW0zt9xvRw0dY+OdmrlNLqIOHSVVwjKJO6utV7nSyqLlre2zt/nAErsoZi2Q8qr9d55
         ddlyjfRKCZZkLJeft0rz8jcsHvsMZyj1c+ProYJVo8wie4HWYCXn+37nwIugSbwBN7qe
         TGPC+98iMbt2ktwjPq/vHoZje2r3ZaalsmLXTtpEcppxOAGvyM14jCTJUw7Wq93LtFpo
         jeSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798477187; x=1799081987;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qQExa8GzO7HFazTHijuAhAPnAlnN2hupFstrYleFxPU=;
        b=uRlLtEfpqamZBPlvaqxuMgqjRZIdD3HeuI6hLdJ+Y4/nJUhIMmxORHaAM4DlcQgcva
         QXiWnBiAmBY/YBVJHRFf7g4Yv0BT6drYORBD/2tDFQx8P1ED3LPsSPPH0yd8agLDjtcW
         jLjueY1e7E0C5Juc13YDUyE4rhr259QG01pRjmXiZeYhHjJBLS8GbANda73edHjpP4kw
         I6Q8DoMgSGCD2gYEc2nuctiYU1clmkZ08WJY4wJ2MK7yCT8ZWs2YYLs5evcq9OlJtc7v
         c0z3dw3k8SgpILRoDEbj6p2FftYpXN8+4UBI7/m2eQ1OqSprQ2UhwmU+9PynQQbUh95t
         376w==
X-Forwarded-Encrypted: i=1; AL+hErG0Vic8syFVgxC9HeZwt0jv3t8EUybmi4siFNBdxehodbM2oxTP+h4cKbw/DFwSFR8s9N+BsC7CbYc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEp/gO/NgFBIkNOP61uWZkH7n6CMBlfB912sIfF1U01SlHB/cd2
	2v1p8dt0YS3FZXfl9w/TwU3AxfMEZHIgMXNCSpCDJlR+xxjiK9gBdENYas9io+PPB8ZUaQMPx/7
	gqPL0LKAHN7W5q6coWLe8Kb+fIJUhySo=
X-Gm-Gg: AZFdTZctL5Xf0BUHK9r05lxz3KUg0WQQk90YAyP0CQ2ZFCmKkTbsm4ullM4SeWHZzRM
	yJv6NkyXNKEITWe+LD5y0JXSJ6I2ofsOkkF7YCPY/c30B5KbOVgo/8jZdK8Tb/Eb4DJ87J7cWD9
	NKqs8jtcU3IuqGDmrORT1W4sGxQvXZccr/ii8P6i1074Hi9c2ANrBLGkUmNNEl+ED4uHGBIET/L
	ts5krEh8gcyUWRSTAb7bYC1Qk3Y3Sovx64dXbOU99qO4EcbN6b03Le3+YpzuHBbGc0XtijfMaT+
	aLdXxR0hnF9MFy0xNS147YudAIXJ+57o4+3jcTL5ZcCIOR0KIc3/5gdQCT++iXrCjZydDEgnrUo
	r3ct17ctStFoWPiECOVxZqYrqRzH0XRC3C8HPdGNIvIE4rvZH8hb/3F9lkA==
X-Received: by 2002:a05:620a:2848:b0:955:3565:6e7 with SMTP id
 af79cd13be357-9562ac99be5mr3696016485a.36.1798477186663; Mon, 28 Dec 2026
 08:59:46 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 11:59:45 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 28 Dec 2026 11:56:52 -0500
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:40:15 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:38:44 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 11:13:25 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 09:05:51 -0500
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 08:53:36 -0500
From: liu1298662399@gmail.com
X-Google-Nh-Sender: AW_J_UqEIkhYOITZZsRiFt3p4n7MHQ97C68QvQ8MmK9t9GKO6ObrA6Jp0Mu-eIBOimkiFJbRrZpkg6AMRk5Ep4c56QF6ypvWQdoPqpK_mz5sqG5kObk_-qKl3XM0vmtozSyw_eBBvu1ziUwFFN8x9f_uo8YrSqKYZ72q9MEUHArUctoAVgnjLGNKz5BL6eXdpMEwkp294QuojfZmwGVqkRVv2K19Xq0AAnzEaT_uyBiLYY1jYMb2nbFj3IAo4SwhFGLCfg
Date: Mon, 28 Dec 2026 11:59:45 -0500
X-Gm-Features: Aa3M54qravSl0cTz9q_tSpglZVD0pgVRiPts9YA7dmLEp1MY9r9-FBqEj0Vr1Gc
Message-ID: <nh-c58308a1-524a-432f-ad8b-7e2696f7094a@google.com>
Subject: [PATCH 6.1.y] exportfs: release get_name() file synchronously
To: stable@vger.kernel.org
Cc: cel@kernel.org, jlayton@kernel.org, amir73il@gmail.com, 
	linux-fsdevel@vger.kernel.org, linux-nfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Chuck Lever <cel@kernel.org>

[ Upstream commit 49184daab01674ca400cbef58ee101dba6dbbb9d ]

get_name() opens the parent directory with dentry_open() and
releases it with fput(). From a kernel thread, fput() defers the
final __fput() to the delayed_fput work item. NFSD threads are
kernel threads, and NFSD reaches get_name() through
exportfs_decode_fh() whenever a file handle's dentry is not
connected to the root.

On a filesystem with more directories than the dcache retains,
nearly every READDIRPLUS needs a reconnect. The deferred releases
arrive faster than the work item retires them, and each pending
file pins the directory's readdir state. On ext4 that state is the
htree fname cache for the last leaf block read. A 64-thread NFSv3
server under a parallel tree walk showed unreclaimable slab growing
by about 90 MB per second, and the same workload on a 5.15 kernel
ended in a global OOM.

Commit 5ff318f645eb ("nfsd: use __fput_sync() to avoid delayed
closing of files.") stopped NFSD's own closes from feeding the
delayed_fput queue but did not cover the exportfs reconnect path.

Release the file with __fput_sync(). get_name() opened the file
itself, read-only, on a directory, so __fput() involves nothing
that could wait on the caller.

Note for LTS backports: Kernels before v6.6 need the __fput_sync()
call guarded by current->flags & PF_KTHREAD, with a plain fput()
otherwise.

Fixes: 4a9d4b024a31 ("switch fput to task_work_add")
Cc: stable@vger.kernel.org # see above, needs adjustments for < v6.2
Reported-by: Danny Pidutti <danny_pidutti@hotmail.com>
Closes: https://lore.kernel.org/linux-fsdevel/DS4PR04MB9846BA3C16BC5ACED8B589228D952@DS4PR04MB9846.namprd04.prod.outlook.com/
Tested-by: Danny Pidutti <danny@lightningiq.io>
Reviewed-by: Benjamin Coddington <bcodding@hammerspace.com>
Signed-off-by: Chuck Lever <cel@kernel.org>
Link: https://patch.msgid.link/20261008140903.2784-1-cel@kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
[ jiawen: Guard __fput_sync() with PF_KTHREAD as required in 6.1. ]
Assisted-by: Codex:GPT-6
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
Backport validation: A 6.1.196 QEMU probe called get_name() from a kthread
and observed the final __fput() before return after the fix. It did not
measure NFSD slab growth under sustained load.

 fs/exportfs/expfs.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/fs/exportfs/expfs.c b/fs/exportfs/expfs.c
index 3204bd33e4e8..2ebdf2cc26ca 100644
--- a/fs/exportfs/expfs.c
+++ b/fs/exportfs/expfs.c
@@ -337,7 +337,14 @@ static int get_name(const struct path *path, char
*name, struct dentry *child)
 	}

 out_close:
-	fput(file);
+	/*
+	 * @file is the read-only directory opened above, so __fput()
+	 * cannot block on anything the caller holds.
+	 */
+	if (current->flags & PF_KTHREAD)
+		__fput_sync(file);
+	else
+		fput(file);
 out:
 	return error;
 }
