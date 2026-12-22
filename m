Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797958524;
	b=bwAhquedAmBJa+IRFhR+A74kgkCR3i2OIxiY21RB8FeMR+gyPavmSAeDB6fU7mTAoRtU
	 /5zmRscmbI5sa2KGW3AUHzBXKnoWyeIA+Dd97NtTqUd8P3fMa+krMHyk5X8B6zkP6IZw1
	 w8Unnq6+NY+mBcckLocGWatBJEO9f+TUca5N4AeZvV9a0aVrS/IsdC8/RYIEDur2BebX8
	 Ezm31jBA3oex7a68s7q7NU3ypRUJKnmT6JBa2lChJuCCLNGnQaVKBm4Sd6FaDjpkvXxp4
	 uNnvrqDU8c05vRXYCEFKhvh8d7ZcL7XN/bIn7EuVoKN2bcBAr7OD6z6U8nKtT2B20ZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797958524;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=ysJsyeCzt2fzuAkwSYKoOP0xH83Yyw7Bb2aecR445xQ=;
	b=HkPR5HAHKlLHzmklaChqZqQzN1cDOzjgLJqWuxS9SNk0VTb59ZyEV5jpUL9BogdE61yf
	 cLyrLmNJCibdNdCkJGKLbiTz4DnbUKmUm5uzJUy/V8O/P3eroU/zcmsl8uzi8ciAk92ze
	 +FhKvgLkxfJNyKKxt7x8fS5/NdguJGOW7l0JmHE82t1yWfdGdr4qmMY+lgyTvj7Iy5mLV
	 1uziRU24eaIPWn7rU1LUYTRBjhTCBNUXklaUF3/oebmf9NOxSD9nLxobkNzWNQi0GQy5p
	 OLTvCrmwNjCP3cd/69tzLHGOm348MAJAUhsascO97JBS8UMUEdsHefoMkJhVF6ZR9eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VVrF+/wr";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CADC606A334
	for <linux-nfs@vger.kernel.org>; Tue, 22 Dec 2026 16:55:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VVrF+/wr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D471C1F000D9;
	Tue, 22 Dec 2026 16:55:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797958524;
	bh=ysJsyeCzt2fzuAkwSYKoOP0xH83Yyw7Bb2aecR445xQ=;
	h=Date:From:To:Cc:Subject;
	b=VVrF+/wrfhLIMaG/2SgK7r1yk2dLBx/7A+G6DHAs7hpzBbY/Gd4YeKyvhWpG8F+k5
	 iNoDgMjvjA7NHyHAgB1O8ZGPHoY3SS6W3ZJcn9/6/AEIVl1D+r8bN8wMmdCXJkKMeF
	 YfS2FMGP0my4nbgqdIfn99TDT7pEHdLbZBzOG3YmRUgNHvnXoNlmbET1iHrinOwPpk
	 W/lrACbDvYqPXLxZmUN4aS/1lgwCOGI4STRvm1+I7vMDQ1wsZGkuwxohQ2BFS02suq
	 REyRAgqo26tiRpQ+tJm5J8KctVxmCNkN6RqfAiMtTAXp1Bxtez4tsZiUqwXgv4hAjp
	 1XveFHrJkGNLw==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 22091F4006B;
	Tue, 22 Dec 2026 11:55:23 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Tue, 22 Dec 2026 11:55:23 -0500
X-ME-Sender: <xms:e6sqa94cUEmzAGX7TlwK1vqIsZVxloIhL0B2W647tqC0hTt0bXhuyg>
    <xme:e6sqa1uSQi1_K5-URfq7JhcSQU_LZ-pQWvt9cCkKX-zqpEoBWa_h6K2xQ79zR_KnF
    rXvGm_0ce4Y-vEHpxDTFQKeLSZDWoivq_kEZEkhxCzz4DUzrCx6h2lW>
X-ME-Proxy-Cause: dmFkZTGfKNvGEGh6SliYWB972+CXerlyVTvN3tVpmxn7A3AsPVRhrBiurhVPGE542PFCf3
    NPebqjdfOdvy/4kvX9V8WrSubK3q28NL/4s//OVEg3DpWJFgLRuf/w0inDMPRAXcHKiZSj
    N/RD3gOAPMQk7m1SNQqBqWH1G70rhqyEjOw6RPPFNT7bj6DTA/td3R5+7Xx59Y6zrlt/bU
    o3Th7pJUjDnSYZvMgKTVe80NTSBh6fr2y0RgEs+BiLAhVj+rY03QF1S24oX1ugreWDoPGJ
    fhOhVYwMfqgdthi6fggtWaN5v899aGI2gcl1Hyhfwgfh9L7Tr4w04cNt4g4zPkNZDappc4
    wAAmEsVQLaYZgLsj4r1bwSLBhOzDMWxTSeT8wfVKecO0+U0toR/RX4y+YdYHsJhvF4S00R
    ww2LBewdj3u1DVpTN+WGP6HCP+LHf0x6fUmlogGPumU1N6w0WtT5ytrWZ7awCoa+HaClQM
    xmbec01PRx9DyhS8La+x73D9I+FLASsgwtLo6Z03a0HHKIhl89hPchneznZaGzUcuVYcJW
    QS+YxCLb9T+miocxP1+rBScF29zGoRH8tjaibHFmWOQtmJ5CQtAeV4M11zFqF+SVoUsWyT
    B8/6Xl/rk/xS3XWiT7bKdw8jdIoD6KyTjFaMdTRfObMYl3fKY31Z+rTfWo8w
X-ME-Proxy: <xmx:e6sqa8Wq0NlmxMJ3Lihr_1u0kA_cmznW6SsfCQKI1tAf6-S5EE7xVA>
    <xmx:e6sqa4U3rGO3dvMfQJq2Ln9wCEUI-N5qYnyZv9cG3W6UUHQIiD23Xw>
    <xmx:e6sqazedMhkEL0VLEH5OYM0lrxyylzn6QTyuO1-8A-nu5SlWUy-7mg>
    <xmx:e6sqa5XbEd9RLMwXTcuhcYyxFP8jDxLve-bzqLvYZRLZFyE7Sje11g>
    <xmx:e6sqa0dmERcfSApOx9pgcAOsQeWL2rBcEkHCOv54LyaDRTqIivsH5yfv>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id E9EC6780076; Tue, 22 Dec 2026 11:55:22 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: ArjmgmepZksw
Date: Tue, 22 Dec 2026 11:55:02 -0500
From: "Chuck Lever" <cel@kernel.org>
To: linux-nfs@vger.kernel.org
Cc: calum.mackay@cdmnet.org, jlayton@kernel.org
Message-Id: <30f60898-8dab-4eff-a6a8-05ae6aa8ab64@slotpi15m67>
Subject: [ANNOUNCE] pynfs-0.6 tagged and pushed
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

The pynfs maintainers are pleased to announce the release of
pynfs 0.6.

	https://github.com/linux-nfs/pynfs
	https://github.com/linux-nfs/pynfs/releases/tag/pynfs-0.6

The old tree on git.linux-nfs.org is still available but no
longer current. The release page lists the merged pull requests.

New tests:

 - MODE and ACL interaction in SETATTR and OPEN(create)
 - Directory delegations
 - Delegated timestamps (DELEG28 to DELEG32)
 - OPEN with CLAIM_FH and the WANT_* delegation flags (DELEG33 to
   DELEG42)
 - Copy offload
 - Block layout (BLOCK5 to BLOCK11)
 - Flexfile ffl_flags validation (FFFL1)
 - NFSv4.0 stateowner replay cache (RPLY15 to RPLY25)

Fixes:

 - The CB_GETATTR delegation tests now clean up their open state
 - The rpc library no longer fails client connections, and it defers
   formatting of debug log messages
 - nfs4server.py runs under Python 3
 - CALLBACK1 scales its idle loop to the server's lease time
 - BLOCK3 is fixed, and RPLY14 is removed
 - xattr and lease-period test fixes from Scott Mayhew

GitHub Actions now builds every pull request and runs the NFSv4.0,
NFSv4.1, and NFSv4.2 server tests against a loopback NFSD export.
The kernel on the test runner does not yet have a few pending NFSD
fixes, so the run at the release tag shows these known failures:

 - nfs4.0: 8 of 711 tests fail (RPLY15 to RPLY19, RPLY22, RPLY23,
   and RPLY25)
 - nfs4.1 with minorversion 2: 1 of 335 tests fails (DELEG27)
 - nfs4.1 with minorversion 1: all tests pass

Patches are welcome as before. Send them to Calum, Jeff, and me, and
Cc linux-nfs@vger.kernel.org. CONTRIBUTING in the repository has the
details. The next release is now open, starting with pynfs patches
posted on the list since December 1, 2026.

Thanks to everyone who contributed:

   185	Chuck Lever
    59	Jeff Layton
     8	Scott Mayhew
     4	Daejun Park
     3	Jianhong Yin
     2	Benjamin Coddington
     2	Calum Mackay
     2	Evan Champion
     1	Minxi Hou
     1	Rida Shamasneh

--
Chuck Lever
