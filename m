Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011612;
	b=IaiNhAntuvlHao0HCEs67aIsi6J0Ho39znI9wzDivYJPVsxLPoqd7KsCKC4xW6WLq6qB
	 VGLAu1PU7Cs0yiq/k+kLYISc5+K+mNmk0MDxOJFpBow95fOsm1H0RcVgr33AG2mG9ITDJ
	 J9kqa8Pmz1Lyj3Qc4pFoRrgVhGgMPuGiqpm2zUjaHK04TQIn132PLdOqacX+E0Lrs7479
	 k21Y1jcIQYQo1Onn/F7+1cg32oE5hZm8GQepv5GbQSg18A5pqj8tCll5QGrfJzOPheZeZ
	 mzkNFowxIV5zztzIoV7v0pfvWfGvZm/MBRCRbAaT9WqODVSys/pbjRcquNSeJvhiTRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Gf8XpmLhBdLAhYSnyCR+2tB77Fa8KDu3hskYiRknt+8=;
	b=Bj5UfuV+qwVSDKfIrdE5fBHiy/wFs1wSxi1VLzZWkxkEM5uAOdkmGEYgBQZ1ukTiUxB8
	 spxWd5Fq40xFOSdJOp2PwRBCjnKMaSkETiRpTiwHRuQeBeOxvvSIRmsvDs40zLg4/0KDr
	 Dq/tiohNT/lmWaIZpPZ84HlKGZgGtNkx/5NVbRQjQtZkQhhC81f9FGy8uX39wQSO1LlOR
	 HiYIVanINCc4LtO+P5NxkQL3pOD6bYMMMjvoRHRjzQiw8CBulDS8IOnZTum45GEWOR8CQ
	 A/LHfICVVSBSBvA28UT/u/9t93EDM/srwmCBpM4uXEQwTchEctjIt8ApwMF+WWxOibA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uMTpHAeH;
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C828A606A31A
	for <linux-nfs@vger.kernel.org>; Fri, 11 Dec 2026 17:53:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C828A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uMTpHAeH
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b02ef6d489so12955681fa.0
        for <linux-nfs@vger.kernel.org>; Fri, 11 Dec 2026 09:53:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797011610; x=1797616410; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gf8XpmLhBdLAhYSnyCR+2tB77Fa8KDu3hskYiRknt+8=;
        b=uMTpHAeHj+2cSX0tlGn/OlYZzTOEgAgitg94paTIYB2tHeVg7rgsET/PRgxtOnpR0m
         RRRZNLOGbPgLPSt4auouFsesh7CXB5R0ysp6NBgTzVWpmrVNCv0sPlMNZTciMkPDe/nK
         UP6eHgUjjnkptSWkJtP/5TL11yHsUW8kEOLp93sPmaDbxNd/aKPUNHVN8OJjGSaJIXDY
         gWvVlk3M0vCmkB4pyDKLrDbZzQV26l1tbF+eiNB6Sk0LAF+Ry3Pa1ZKD6cpvi56ONW9A
         7+xL2896m54Oauj7lwyEY6RFFX5YBnCilmf9aqUufWYvubwgitlUTPlP1IljlmPm2Zc0
         E+Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011610; x=1797616410;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gf8XpmLhBdLAhYSnyCR+2tB77Fa8KDu3hskYiRknt+8=;
        b=m/fePA4rSFC1nMEuAvRcIiBb3guKWBh4WR1XDvjNq4+jjeuACH6ek9koZcmnlJX+LE
         Tr+zn7GwuJHSdaG+YX9spMforJ0k0bIEUVwdxRf84N95OnzYSgChVm5To3NNVEbYNYO8
         PES/5nXd7DX/8tiHivVbgq8S6pOv+xd+SmQtzA+bTujVT4udRKpe87ZQzUDxjBak7q7d
         J7aXEk/algwdIeY8wTtmLvw/cNoNMxqqshXx+KHDIsRMpVi6Zn4N7unWZxNkCCZMFlpX
         g4lQ657lxLCb1xG+gp22vswAE39obeGmFCElqEw7stlQKji6y/9pmL+WU79M2Blwquiy
         ov5A==
X-Gm-Message-State: AB4q+uHBeoWIeAmdYg2s44fmmdct23JjXPxFpY8Nx0aRGsIO+d2sLrS4
	oW0MkK2CumGSiGIsveZY72GZJ10kJOqb0wmISvKlq9DZo3Y6+hw8EbxMbIIcjaWJctT4bN/Y
X-Gm-Gg: AZFdTZf9dY1PcBwQui/7wc648G/nwxKvxfoXvmWdd8oEZvTd97sLmHDkWD7s5Bq5gkN
	ptaV6lA24kc4MjgpbgftURTs6zNGziJVaUkf6H2OQh08TEVYnZAqsxsdykOua4yL24PcxsKJH2o
	7idvYq7x5FIxVy9QEQyZc02Iz6CUy/rZSE8vgH948ke697sjH3ElGAUgYRnW+VckoVHMFb7NGHA
	fX2P1Xosl7Lh54t5DdexyMJFFYd7RCRTIMDCHfl53t7SGoqml64DF5y9Scsvue2vPJyrDkizK7I
	GHjYTVPI9j7UICR1SgyuiWbye/A5KgB4a0FbhomcybZTePteO85T37wsce8S9Fs3mYp212q7jr8
	CUr6C1E1S0APvm7YshNv5e3ZzUbLdg5aBEvUCJtEjapPjBfAeRKtR2QqTh7TaHAyS46XczEqQbr
	Wh0knmg9EQqE7Io9UE2KdJR9YIB+WhGHRAW+P1K1Y41qBolKSrnfURUSSxvylNPxH03hXZFjoIc
	D04kJez/iKqaFM6iBT4MBBb32IOb42kVnwW573IkUTWasXI6Hlf1dUddV8xxdqOeUElouJ6QFat
	FpiKWh9NDm5e5RMxjX9CVKUjfFL3Nr1BLpF16Y9K9+nCdOYm
X-Received: by 2002:a2e:bd03:0:b0:3b2:7fd0:a2f8 with SMTP id 38308e7fff4ca-3b2acbba226mr8578171fa.23.1797011609742;
        Fri, 11 Dec 2026 09:53:29 -0800 (PST)
Received: from desktp.localdomain ([46.187.51.126])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b2932d301dsm6579331fa.38.2026.12.11.09.53.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:53:29 -0800 (PST)
From: Lemonlsniket <chernovyaroslav228@gmail.com>
To: libtirpc-devel@lists.sourceforge.net
Cc: linux-nfs@vger.kernel.org,
	Lemonlsniket <chernovyaroslav228@gmail.com>
Subject: [PATCH 0/3] fix build on clang&lld
Date: Fri, 11 Dec 2026 20:53:07 +0300
Message-ID: <20261211175310.490754-1-chernovyaroslav228@gmail.com>
X-Mailer: git-send-email 2.56.1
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

small fixes building with clang&lld

convert k&r func to ansi c(fix clang error with c23(only glibc, on musl clang use c17))
move xdr_rpc_gss* from DES_SYMBOLS to GSS_SYMBOLS(fix linker error)
make TIRPC_1.3.7 symb coniditional(also fix linker error)

tesetd with --enable/disable-gssapi and --enable/disable-authdes with clang lld/bfd

Lemonlsniket (3):
  Convert remaining K&R func definitions to ANSI C
  configure_ac: move xdr_rpc_gss symb to GSS_SYMBOLS
  Make TIRPC_1.3.7 symb versions conditional

 configure.ac        | 10 ++++++++--
 src/Makefile.am     |  2 ++
 src/authdes_prot.c  |  8 ++------
 src/bindresvport.c  |  4 +---
 src/crypt_client.c  |  5 +----
 src/des_crypt.c     | 21 ++++-----------------
 src/des_soft.c      |  3 +--
 src/libtirpc.map.in |  4 ++--
 src/svc_auth_des.c  | 23 ++++++-----------------
 9 files changed, 27 insertions(+), 53 deletions(-)

-- 
2.56.1

