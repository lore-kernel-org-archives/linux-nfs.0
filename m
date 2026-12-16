Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434345;
	b=2sSX/chiOy5gzPjAteqUlJXPRfDzyqBJHMKxfPwV6PpP/GkwAuXe95gU6dJfTnWF8jNE
	 8gRYb3PkxyBxWTdUzW3SxQttGMFZaNhRe+br951fuKbtnPRc3ttjfTnz3luAzwSVlS3sx
	 y3KpNoaEz3GGgddTdnQKS1wGjq+OxzidL8nK2tDl6TX6VT3EzcHCl6GmjigjsTSYHDe3f
	 XgIkbHOCHapzo8vYf4pVW9MIQ3KzhQaS55iq/B6qFpBxfaL/Bq1cU71OxLdVC437Fntm9
	 ZPynMChkkoQUtY2/NxrC4az1F+A+7UY2MLpnhlc7YuMDQOuYa42y/g+DmFECGwztgOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4xYeS8GOVpYMQikkDss+vaRMahLvc+R+0dhkR6pnHc8=;
	b=icfAhh4AwoV2q2cvpWA8TWpVlUEPa5IvQCZg9cPlfDqbQnq4RZGsfc/hNP0yj1VMxjUX
	 pqyd8RCjYmNvTRoD9VXKXSGk5gApEXNMKOLDNHbdbBSW1uPRM20ArnEC9dFZhm0oNQCEw
	 D+xhI5Nb/Ihmk3CdsVamodu8M7p54/l1KMs6K3KUpD7hyuuSnKWHW950tHYWinfRO1z6v
	 9AxVjGELDcCGFX746zzv2VrQIjVo3Aa3eKmtg0+zPCpjotSV54MwE44VoYW+1ca5pSigU
	 UfihSTZhIYesWvOeBWOgwOTIFPU5b14wBdx+kyhZmbXyGN4aMPJ6iDdVCcawhxkdAmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=i4zajFSJ;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D809606A326
	for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 15:19:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D809606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=i4zajFSJ
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94a08e4f95eso183438485a.1
        for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 07:19:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797434344; x=1798039144; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4xYeS8GOVpYMQikkDss+vaRMahLvc+R+0dhkR6pnHc8=;
        b=i4zajFSJO2PQlmHEJm7CVgdZXz1K/0EofM02Y1twtPiKnpuE8CQYfR8P6PTaqJIqBT
         mNM+dJDSPYquZUwFpRczycwmSB8BTYwvU64VMpVgZNmjgaVEm6DYpUkBJjPRE3tAUkBw
         GeQ1wuLNrYxnpI1cpsSYS4qWrruTw6PZMOnfA7ZyCZdkTu301M4nb9/jwfDxa3VRediL
         ngsfk35pIkOtrygdeIjE07bDeRysn2dU3pviTGyqLV4yfvv6sNzlB4DJMoPSjyiFjOAv
         0yuB7QE4ovh2I+elqPCiFUqpThgBYyPM9g/YhxUUoaAtJvBH8nRze0hV0/RyT4y+N/A9
         Qcdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434344; x=1798039144;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4xYeS8GOVpYMQikkDss+vaRMahLvc+R+0dhkR6pnHc8=;
        b=YiJPJZ3WLUhQwippBkK6jPAHmi1zPurdHD9+GaG3Dodma1pOrXXyEepi0Gto8iEApj
         jCmWosURs3M1S0cb7ACRqAQSyM4gPfcB6okT9dJ50JGtBCWvRJzI3NG0NB4pQ/1Dyz84
         HMk9u2pDAwbeXh2nFaf7jSjJ2Ks/Pf5gr6oeFkjsrk7ycLZF5QtB70KVZ8Ie9GYkqgyJ
         /agMit4BqDjkLnOB0hWzwVyFEG+0dskv/8hMEYwVdIeosxCBACve76DEUfA53evo50wq
         CdQsi64S9b5WPztIskphpHsBMWWdf703xwrCsycd3jyHdmGXeEhAV+oDZ1Us8FqBJpLX
         /DyQ==
X-Forwarded-Encrypted: i=1; AL+hErFRoTh9SihYekLLTyKA3I1jP9RxtouyFPTH3aB7Hzr72KIu7zdj2J9yClVRmWhigeBiHzpAFSLIOMg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwLNwBe+gk11g1MSAxRy51cooVQ53RR5aWvOl8h1IIpUyIprv1
	wY3vit79VEG6qXrWMCfL7T6NNz19wkWuIrqxET9ulOj4v+xD7crdvkSriJmhO5TMEvU=
X-Gm-Gg: AZFdTZfH98OvwTNDkk0azdLjiRy4JWCMIczvlStyC+0hDH9ZpV+HTuXxX2yF2QKrk8q
	ILvFMZSZRpDuXC3QljkNqs85f4f09L6UsBp36GjhhgPr4RPLkPByVpt6W95KHjv/v/GtrKTHgbH
	RnVAZ6QVEji659kNEHRf7zuwSLEgiEjx85aZJv279IBRjvtMG+OgMG32+Can8R83I0kFuUs9Lbz
	VHXnuLXvOmK1I/mWiHIQWUqntJOWAXRbcaF6rqWc+2wuAudeH81Upc+MawEQySKr6ffwo2YEUri
	RXCAfzjU8ljlXeeTSO8UJ/xUF6gbb9Et5zkStkVgakXkq/e1XZEZXplzfHVbAOAhr8vVVsTR/dz
	ccBxKnA3tnT20NAfwEhsOU9pBEcANp/JVjDXOpQwfeBRFfxFyWqn+vieMGE0AKxJG6HQlKuLiJt
	016ywsOQnpj8EsdVjy74M/ALrl+5dj2hVbK+xA7VGQsanE1r4LKn2gqM/VqviFvyj5xnPRDd0ra
	goaGMzURtWY16nj89EnyaJAUmK6fc0L3SlHxVkrAfN7lnoLHts6mbZM3u97qYXawUDQYPM6eWWy
	7HFJhfgActFvrXMUFYMWXMVKoPcnE8NW+9u6IYQkIVAezzmtoFY1VBWSEkB6VTy1meysejIo2BS
	xi++zgAX6RyFnB9GaUnV0Mg==
X-Received: by 2002:a05:620a:f0f:b0:949:7bb1:ac62 with SMTP id af79cd13be357-94d7fb6462amr464715685a.25.1797434344294;
        Wed, 16 Dec 2026 07:19:04 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:5c5f:7c42:4d6:82a7])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94df6075427sm87976685a.17.2026.12.16.07.19.03
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 07:19:03 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] NFSD: Reject netlink export replies without anonymous IDs
Date: Wed, 16 Dec 2026 10:19:03 -0500
Message-ID: <20261216151903.84009-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

nfsd_nl_parse_one_export() accepts a positive svc_export reply that has
no ANON_UID or ANON_GID attribute and leaves both IDs at 0, so an
all_squash export gets anonuid=0 and anongid=0. Return -EINVAL if either
attribute is missing, as the procfs svc_export_parse() path already
does.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex), Claude Sonnet 5.5 and Claude Opus 5.5; I reviewed
both of them.

Fixes: 912fc994b920 ("nfsd: add netlink upcall for the svc_export cache")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on nfsd-next 73e7992fe523 (arm64 QEMU, KASAN): a reply with flags
0x242e and no IDs was accepted before the fix, -EINVAL after.

A reproducer is available on request.

 fs/nfsd/export.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/nfsd/export.c b/fs/nfsd/export.c
index d952fdde7314..ada43d1e74c2 100644
--- a/fs/nfsd/export.c
+++ b/fs/nfsd/export.c
@@ -1060,6 +1060,11 @@ static int nfsd_nl_parse_one_export(struct cache_detail *cd,
 		/* flags */
 		if (tb[NFSD_A_SVC_EXPORT_FLAGS])
 			exp.ex_flags = nla_get_u32(tb[NFSD_A_SVC_EXPORT_FLAGS]);
+		if (!tb[NFSD_A_SVC_EXPORT_ANON_UID] ||
+		    !tb[NFSD_A_SVC_EXPORT_ANON_GID]) {
+			err = -EINVAL;
+			goto out_path;
+		}
 
 		/* anon uid */
 		if (tb[NFSD_A_SVC_EXPORT_ANON_UID]) {
