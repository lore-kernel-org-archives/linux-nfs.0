Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611272;
	b=4xaYTQxfOYfBEjF3ihXrRo0Th7wqIFcE7VPPRmrlC6eYECw55/gwWQU/4boPlZGcvSZ8
	 qNC8mOfmPsz4B8xk0G4VLJb3FWRbHijwCjO4U0t6ju7WLFv80IXlKXKa/rJ+5Hy+pJ1JV
	 6VSjosB5jQCKYRnLRCH5jK7r5PFMLwjCErZJ9PfLKIHKMrQiWtNAho4F9Na5N5YsxPkhV
	 4ViwolhZFAGBg5SK3gPL6E3mwqY0is5lRf/bzeog45I6FqqmHxrkzWgP5b3zhjsulbT40
	 yUAeHN+IdfItU8nTPtk5f7DoR7TSpg1IrHlDyYsZ9YjSPc/3rVai+GhSLi/zCNk2DnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611272;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=DJdRULX6Z/qYinr4DSqyS31EXK8xamMaQ21PHkQw+rQ=;
	b=cm8b7GLKmNsWq3p8a/Np3EtcTjJZ73ZwJTHqQAymoNcKIBxwgY0ltl7DEfNiS6D9pQx/
	 2J7iZt1cYFM3b5J88X4sDor6gDPaHFmv4piWsNQYpR00B13X7LfPWglCK5h7NHkHIrkAz
	 w1bW4yb5QjuQkbNDS0cNcgJbFwEZNrrCMl54SQMwz2OydYWfxRE12sd6TnFamTibA8peP
	 elyyrkaVfV5yMSvIhqg5C+o+Wl0cjO0yY8tI6yK7sFOA2i6zuqCigskgASflNfbd71Fuq
	 Wp/FP+AiOpui/QHR1GiIjwn+MORUGU3OoeNIICp7KwW56ab2s2l1LHxdl7HhcZTb+UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k99IfNOj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 346D5606A683
	for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 16:27:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k99IfNOj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EBC01F000DB
	for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 16:27:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797611271;
	bh=DJdRULX6Z/qYinr4DSqyS31EXK8xamMaQ21PHkQw+rQ=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=k99IfNOjG2f04C23cm9Dr4CPj/pHZAbtuzkPkBO1JpOsQQ4G5rdCspBme+Yu6v2bX
	 7hECTYi6odkOurH1XkIYZS9VpeyXkHsAsGp60BFoGzePGX5r8JGo0ScFJcD5BusnjD
	 vInGps3EphDR6Bw2ny69FytAXsnB0ANSmyHl/jIL5KMakkiImwoflN4o9/qTqjIrCe
	 j8Vj/65/1AfgY57Vxe/cKVg783RjAHSRYqLNUBmzdChW1eDCPWRfHSvV/EjiMNZ8A5
	 XcKiVwkvnDXU0argRfUPT1f1EQMsCTq9BTTEny+uyY8huCQxlyK6BvRFyWudUwapCA
	 jh8nC9Qr/xdpA==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 0A7CFF40066;
	Fri, 18 Dec 2026 11:27:51 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Fri, 18 Dec 2026 11:27:51 -0500
X-ME-Sender: <xms:Bl8laxlXz5ovTd3f7kK9ywZyz_IEioNruiTGkzCzC3tWiFRxilit8A>
    <xme:Bl8la3pfIwfLgUu4O5IgOAvie2wguDs6JCjmrGRgCg-1DS-KV32naHrF3QitEK5k3
    JigoWHNIUTRAnrbl8_Bghcsz9VM_v9Fq0RQe3tpIRz6xRIBXFJ7g61h>
X-ME-Proxy-Cause: dmFkZTF0cyLwMa5yzyeHfBbBqIWzZX4DSipt52JRsoSsPCljQIhssbhGvPNLLCG1n8bzp9
    8yr/eHYTItuDa0oYpouvEyI6spNf5/QhNQCrFxaVKNFQ/uoMzwqjJM4+A2AnFacEHsLTTf
    XG/kTVcuVoobhmbcCUABLT4kuufce9DFOUhHlVHd5PpwRFBFhgUHg6Q80JgqJFcCnlKeCy
    d6e343mtXPOqXlTo1oo4Sznt6y+E8OVHt+con6bGLd8RkmkO3SiJfpbzrLroFi9INipymI
    Oh/UOG5WEgwauTZOhYhqUm1R1slGwjnaDcIEyFHykjveo36BIx6L2ptUu1sDcnBd9CZeBe
    NPGcny76xaUloj/CjKH/UR6fPowk1nUyTnOgxnRdpd7RuDsTANbBH9ezCfDm4LNk3xA2Dd
    nr1qawEim8Uz5NqEuN8Z1zoKwnQnTcTSBqe5Y+VRZJjHLDfg9dqf34i1z+ovRwnf+IjO0O
    3mSGjg9evH8Ckh9vLATip1jfzU+sgHi2sO/NcduyuE7NfrHKg4mBF8kITWYmcsd1uDadm8
    mLjxDgXfPUKhK8ZBCxAFtVh43rE8iGsky0xUNitgylapk5lPjnAnmCiZ4t96WijzhkmRj0
    xO/2aEccCiLWW67mOusg04JhSuMuDGs7gqQqxMNUmYOEsNltvKtiIsO4N81A
X-ME-Proxy: <xmx:Bl8la4S28b_UTyfbg6DCJnD8grHdqWDXMMGP1P3xqPdJ0noSDb2exg>
    <xmx:Bl8lazuXb8XlpX2NfU_5KRkLNPTL8GtaCDeF6xszA-cFozkPG9G1fg>
    <xmx:Bl8la9bjjNCuTeuAJQk_hsaoiDNQobim_wNQy-k6lz37VkrVD-bhXA>
    <xmx:Bl8la4sxj5vAVaRVycHQXaCyUEp2lFPVVF_hwMwGHQttV8R5fFBIeQ>
    <xmx:Bl8la_GsM_QvZaAmSzkp90JGrVYYIx1OQfU_vlrzNvUs6bH_tJ_ouhp_>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id DBBE8780070; Fri, 18 Dec 2026 11:27:50 -0500 (EST)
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
X-ThreadId: A5CVKzIX8g2g
Date: Fri, 18 Dec 2026 11:27:30 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Zorro Lang" <zlang@kernel.org>
Cc: linux-nfs@vger.kernel.org
Message-Id: <a3232380-e06d-4573-a61c-1f9fb8ab89a8@slotpi15m67>
In-Reply-To: <ax5zKS6O7HHO6mLH@zlang-mailbox>
References: <ax5zKS6O7HHO6mLH@zlang-mailbox>
Subject: Re: [Possible Bug] NFSv4 20+ min client recovery stall after server-side
 exportfs -u
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Zorro, thanks for the detailed report.

On Sun, Dec 13, 2026, at 9:46 PM +0800, Zorro Lang wrote:
> When an NFS export is removed (exportfs -u) and re-created while the
> client keeps another mount of the same server alive, the server sets
> SEQ4_STATUS_ADMIN_STATE_REVOKED (0x20) for the affected state.  The
> client's state manager then enters a recovery retry storm

NFSD sets that flag in every SEQUENCE reply until the client has sent
FREE_STATEID for each revoked stateid. Each time the NFS client sees
the flag, it schedules another state recovery pass, and opens wait for
the state manager to finish.

My guess is that the NFS client has forgotten one of the revoked
stateids.


> 6. Server side stays healthy throughout: nfsd threads idle in svc_recv,
>    /proc/fs/nfsd/filecache drained (lru entries 0), no XFS errors,
>    xfs log head/tail normal.  The stall is purely client-side.

Could you collect the following on the server, as root, a few times
during a stall and once after the stall ends?

  # grep admin-revoked /proc/fs/nfsd/clients/*/info
  # cat /proc/fs/nfsd/clients/*/states

A network capture of a run that stalls would also help. Please start
the capture before the client unmounts the scratch export, and
capture full packets:

  # tcpdump -i lo -s 0 -w /tmp/generic-672.pcap port 2049

I'd like to see whether a CLOSE or DELEGRETURN compound fails with
NFS4ERR_STALE around the time of the "exportfs -u". The first few
minutes of the stall are enough.


-- 
Chuck Lever
