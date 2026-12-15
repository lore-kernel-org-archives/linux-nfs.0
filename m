Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351918;
	b=DtYhIreM8wZrMt0aSfDdOyhLuF1cnhiwMh+vQte369LCbmtziGsXW16AN5vYJZdGbvjv
	 y9kt89jH6gAW9BdnteN6PWiPdfvyBkhgLO5dWUxm/aXyuKU2NjTyqBU5KOqsVcKlFHuJi
	 merySpWGxQWfVBo7RXj9aMEt+piO2w1owt8jcCA2Ne+dfgCEW8FtxaRe26GiEE0qZ2FJ9
	 H9AaeAxuo2BDiYYNMNSnoOl7MWCc4LEClTxr5o0xLHhNirJzoK+QHV5MgOTB8elqQKv89
	 kx2WCHrpK3VU8B3b2boTRFrdGXids9ggOokmd6fvrw08tIVrPLSqQIL8Z/41xtKfZcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351918;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=8g4QPGRD6pOUbZA6fIc4GxRV4P7N2HOeNNcbC1Yqr7g=;
	b=SVQpmhNORd9uoB/rN0rY0Vxi85yGDmjX2NO6i8bgy56Q0p4tL85mdN/4krlXmS6WE6pn
	 J0BeWQOxzpeMMxYGHynHg22LhWHe54w3LIN70a3RAiA9DnZAKJEbTDQRgblTf2obayf1S
	 gfllsWoUrFPX1OT8gLlJJiiG4TU7p1Xss2VSOftn6GC0P1ViEsNE92ilb4GQYEMVDrrkA
	 2vQg30QOZJKaDl0cF6Q7z4VBS2l/4HOsEs9Enn2kvnQa6vhCRgR/1dEMdJnCaWcKAk0Lt
	 EvNx9Q4WBu+dBcciIFDhUQ51TOD17aWKGpngLgcuc8H3al4l2+HIEZbQZRjI9th/kbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OzqrBeWk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AC9A606A31D
	for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 16:25:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OzqrBeWk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F23331F01564;
	Tue, 15 Dec 2026 16:25:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797351918;
	bh=8g4QPGRD6pOUbZA6fIc4GxRV4P7N2HOeNNcbC1Yqr7g=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=OzqrBeWkeU1g/Q4uy7o/w82DP85O6b6fgskM+pv5PE6aNhBJQKzqwqY7mN4suelZf
	 Qao8tOhuDjrJm95R6CfwsgdX57rat1fLJAa8B266cuZJWwW+olHM5GE/q3Y89GvEn6
	 qtwWU4qTYst/ukB1qC4/oSvA6sjCIFXvkmajG93tztLXrNmTOnyj1wfbDR7A908loq
	 pfplFP2qzMKJV6Qre3cFfElgPvTCqerlwRid6r70FTyWP+3qw0eyP4NNdbwqj9HsBr
	 PkUYZqfOxHbBtkfMoVhkaf7V1RaTEf8g5GSpl3HpsV7xcJhTge5D0eXmXS4utUTP1N
	 GAts0sMYnSZGA==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 5CD99F40068;
	Tue, 15 Dec 2026 11:25:17 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Tue, 15 Dec 2026 11:25:17 -0500
X-ME-Sender: <xms:7Wkha7w9MY2EVHlrmv0WfT989lOPl22UCOrKuh02GbdWrtUmcCc03w>
    <xme:7Wkha-EETShy86xTMUVtvT3mhs2qls3O8QD7qspIFihK9g2tdJFQ-CLz1Ul2QlLMx
    1dNWYBGiOjOU_Gm38gThNRJlcq1MD9apsVf9kJ4HdDQ_e_bl2OW1D0>
X-ME-Proxy-Cause: dmFkZTES9FIiu+KI2d0H1c/vRlTFJdC3+z9Rg8SIlkcGnV+ZlShGQ/BJNqGF/w3rEQDrxF
    AFiZ7w31y5rUbQXeAmeSVRuZwPZEgIAsWa8ft92fqvxoZYV5i6AjuHsxwGcL0FRaoBNBtR
    98BqnCHdXTkB7x7v8xor7MfH5W29GXQfWSi4JzQ8sV13TjYq+WaAv6w3nGHaluvaFtZHO8
    qNuCHVhGFvYFS9/zdDKeNsPrPqvho89tmN6gNHQ+QHVhPH9smdv1fYyYpi28VOzYPxETUI
    abhVUlDsvQdAyejQq034aAfbApbnccgzvg2UN1K/gb5VnUyfkpaZkH2/SdxzfXiNTz9gSz
    rw8eQHyRIdsv9572841k7Djb3Y1IdcYhwSsMJ12taVXPv+P6z5ELT916/TTSjSlWXS/ELP
    0hefPd3iDoROXSCA31DcaOQpASRjcEHOtHPaHhkLh5lmZ0o7Zo9EftFMs1PqQZv1sOWipx
    OpuCTYJff4TbYTjQ3Pf6yyJjuQXHWcnixb9DVEzCke2sr4If0BQPL3Qxde38lU3xjOqmwf
    eDPdvPANHd1cXubjQGr2i9feQ8QZJOgNvGomBAD7nN1KCdKz6PN6twyVdAeWkRjpoOd8xM
    UR9op4ZRawyev/nVtaYVkdyosVgpljfmw9JlhaipDpk5ZE+p5fdT5laZ7kHw
X-ME-Proxy: <xmx:7Wkha1Wf1NlQpzT4TF2sw_0DnBJ0R5CnrvNHg4UX8sJFFr4udexRQA>
    <xmx:7Wkha1u2m2kWfJlNWYjiB8ZZW14qq5tz-3hjx-QhBaB4xEPyU9vfGg>
    <xmx:7Wkha5Vw2VAiqJ4vFWG8WiVmMUtvtewmt_DoJBp5hkDTmpYUSm_Nxg>
    <xmx:7WkhawmORSo3DpnKKzXKKXqg1fxnoUCECQwflt2sc1NbpHj98G99QA>
    <xmx:7Wkha6adb6kQltB0iNwiS_evZRHS3tlpa28YNOLePwHww6RBhnnD_omA>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 3E641780075; Tue, 15 Dec 2026 11:25:17 -0500 (EST)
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
X-ThreadId: A4DMzKOtkpr-
Date: Tue, 15 Dec 2026 11:24:57 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Roland Mainz" <roland.mainz@nrubsig.org>
Cc: ms-nfs41-client-devel@lists.sourceforge.net,
 "Linux NFS Mailing List" <linux-nfs@vger.kernel.org>
Message-Id: <6b7daadd-70f0-4279-bcea-42162a9c0bba@slotpi15m67>
In-Reply-To: 
 <CAKAoaQkpA+UKqAUAFAB6gRYZ7NCFLjYGmtpQhKzwDfGZsyXHAg@mail.gmail.com>
References: 
 <CAKAoaQkpA+UKqAUAFAB6gRYZ7NCFLjYGmtpQhKzwDfGZsyXHAg@mail.gmail.com>
Subject: Re: [BUG] Linux nfsd returns |NFS4ERR_OP_ILLEGAL| on trailing |GETATTR| after
 multi-page sec=krb5p WRITE (RRC=28) ...
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Roland -

Thanks for the detailed bug report.


> Is this a known issue with |gss_krb5_unwrap_v2()| or
> |nfsd4_decode_write()| when |RRC| != 0, or when an operation follows a
> multi-page krb5p |OP_WRITE|?

A very similar issue was reported in October, and the fix for that
is in my nfsd-next branch: 5b44f1a7f9ab ("SUNRPC: reset the svc decode
stream after unwrapping a privacy request"), by Marcin Krystianc. I
was not able to reproduce with a kernel that happens to include that
commit.

Next week, I'm sending that branch to Linus for the v7.5 merge window.
The commit is marked "Cc: stable" so it will get automatically backported
to LTS kernels and eventually make its way into Linux distributions. The
Fixes: tag in Marcin's commit suggests this bug is present in all kernels
after v6.3.

To reproduce the issue, I modified pynfs to send SEQUENCE, PUTFH, WRITE
(DATA_SYNC4), GETATTR with RRC set to either 0 or 28. The results with
sec=krb5p:

  WRITE size     7.2.15 (Fedora)          nfsd-testing [*]
  1000 bytes     OK                       OK
  4726 bytes     NFS4ERR_OP_ILLEGAL       OK
  65536 bytes    NFS4ERR_OP_ILLEGAL       OK

RRC made no difference on either kernel. The same COMPOUNDs succeeded
with sec=krb5i, and the written data was correct in all cases, as you
reported, which gives me some confidence that I reproduced your bug.

The Linux NFS client sends some WRITE COMPOUNDs with a trailing GETATTR,
but it ignores GETATTR failures after a successful WRITE so these
failures do not appear to applications as I/O errors. That has hidden
this issue our test environments.

To confirm that Marcin's commit addresses your bug, you might try
testing your client with an NFSD built from the nfsd-next branch in my
public repo:

  https://git.kernel.org/pub/scm/linux/kernel/git/cel/linux.git


-- 
Chuck Lever

[*] the nfsd-testing branch is based on nfsd-next and contains all
    of the commits that nfsd-next carries
