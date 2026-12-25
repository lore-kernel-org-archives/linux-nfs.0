Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216456;
	b=EOUFDtK2p6v6gXZAGxy6pSZAklf4jiOS8yhQ84DEn0OGUIg80zvV8ArhmkyUbbqDg6A0
	 rbDwoTK9bhIwt0xp8ObjAc3vy2ZzTk7aCEVnkZtzx6iF/UpbLnvXK2vVyCObtRPlMbxPU
	 p46PUxp/a7lydVH5krF1MuocckaQqikLwgnahStyDekE0SaGSeMScOwaod5mzQwA4oLqD
	 hzXcS2lnHOWps69RXzK2pi1kmPYUshm1h0PejKLa7D2Y1XVcTcn1v45T6EmHZvrc4wP+H
	 De5FOZqDoR8ocqkdvjVZ/rTZZATmBJg4pSYETX2hjAN4ThoAKw80Xvj9sguakilaF1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216456;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=lAb2BdzLZsV5kHZw5Y1/AEJdMKmrIn9ACEVUaqdgOUc=;
	b=rpt+zTdyQsqAiTi71B3dhM3E0IDaeuVefcRhJgwEsYprPtlP6JO0O4N4Q+Saqe/bPRpr
	 cnVF4zM5CrbcuvtXjLFOioQL3JHITCV2RzkYBOS1cdxAWgC0WXF0TVcdINE0zSp9ga7y6
	 masem5R1N2zsfvixkGFyjbdGN2AT0MnhkIIObWEymjckfFUky9/i54mP4n9s40j0d4+Gk
	 Fs9gUwj+mRhrNOTRCuJoZsJPl4XN7Hzi2nvwP4XTT6tRwPK2xyKe7tBBCiJXWbzAcFGid
	 T4GhlDVWvPhyocypMg/NVbPp6lc0s7rXBUqFnO/v1Mtq/VG7Z4+LgR/E9DQHkn/8y7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ch4/SlFp";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A566F606A31A
	for <linux-nfs@vger.kernel.org>; Fri, 25 Dec 2026 16:34:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ch4/SlFp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA6861F000D9;
	Fri, 25 Dec 2026 16:34:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798216456;
	bh=lAb2BdzLZsV5kHZw5Y1/AEJdMKmrIn9ACEVUaqdgOUc=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=ch4/SlFpFqttUGdyGpyN2YGqaTQptquWLzTpMTfxuXm5M/frNiFEo2y6a22bQYcBC
	 Pi0E5gI6CbyGc83OBC/YisaAsXx6I6gTxNFLIL4XCK+BJL0czp+rq9WROqWFYBCviq
	 Sper+9XG/31qYVTQkPa9KyPzPEJRj4qocm3RQA4CRmTsTheohc8zY6rklitQ9UQXi9
	 2GVgLvsX9eFDeJ/i5Wwv0Qm4ufPPREBK84brg28Hbg4oSFmFAhgitxasHXNxY18muR
	 f8ZrY0nlJYCMX1zH+YWgabd7gSW3o3ZhtA2Cbx3SveNnM5XCIXvvxjDO+XU/Izov86
	 hU4VH8esMZqig==
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfauth.phl.internal (Postfix) with ESMTP id 248F0F4006E;
	Fri, 25 Dec 2026 11:34:15 -0500 (EST)
Received: from phl-imap-15 ([10.202.2.104])
  by phl-compute-10.internal (MEProxy); Fri, 25 Dec 2026 11:34:15 -0500
X-ME-Sender: <xms:B5sua5VRrsgk0dOGg1e-JRH2lRxkzvZwKQZku4EhcvqxSJsViKaqHQ>
    <xme:B5sua0Zub1aj-sf3ccT_1WZ879T0H47ijKdWcQyC-g-NTXVWdBy1VJhZ9EbJwzcyD
    ZbU8MKoFa5ULlsYDqN0lp0-OWb-AE6RTpgvqG25b2HBd-foYR8Bzg4>
X-ME-Proxy-Cause: dmFkZTEywtPjANRznlSkVCa2/AAGNwDZsKUNYmjbS1bqDs2RrfxxOYjCpv0jUnmcl6YGZG
    XAqCtN5nXWNVpLRZ3P5ZZzDaWOw0VmgiERwNcF37wkiN0A+5VA0BXv/0XVvZ2ETvs0WJuj
    iEbjX0mKW+ExVndA2cgKr9OIge3tZqeHrAQAYaUMjsZKIH35vsvS+lwaI1ZwjZfdYn7wGA
    KjD+OzcMeVbORURw5Nf/3MBhgCv9xIeTqsZo1VGdZcTKDKUIjXYlhAgLawya9FKb1TLaR8
    wyQXWA4ejT6+nZOZbPKLbU0iWrMXYuYZGpoXJXuFdAvaNXGm3r0INaGu0pRvwtUMCNrYHZ
    2z8WQMHLBHJLflfKQteVSrfihrZwbXqiiZYjtMsJ/EEirE+WyC7fb+Q7MQBlZks2GTPmKE
    qM+fXI+aCs3Ro957gNcd2+9nL0AWN/wlP8ZrY1uzxrnhnS7k6tqP0ZzyXIsiKbu5yzcBP4
    jWWLhfU/wcNXX73zI7md9s5SyGs09xwgArKJp4PiEC0x/HwBLwwdw8rQF9cyE9ZcQwhxAI
    Y0ym388TfkxFyclLsHIP1gzunIF0yTO/3i0R/3hITmxHLTu8NlowfujEvOe/WPSkb6H0Lt
    z7ap/ODH9Zefi67XtR/eeUrk4CKXIlOsUgemlIJPBdd26zzdRbYHnJASv3Qg
X-ME-Proxy: <xmx:B5sua5sCOLTBtNNi8fh5EB2_7ePfJ0FJlu9jB5W8N8aP57XfXhNngQ>
    <xmx:B5suazLMw23xTfNCWD6_ZVtZ1ppp2W13nP7BhKXVJvmluJgmYJDy-A>
    <xmx:B5sua6-xn4dUXM4QgcJcE7RW0OYLs6qyxYKEI_vMIbviRK_HXm8yqg>
    <xmx:B5sua0xBQxpHICts67kYEHYNKK0miyj3vTF16c-ml0zpi2IKueUUcg>
    <xmx:B5sua_5wNyk9XTmt82F9GSdOlIpwXuTszQZYgm9hoxfHqOifE1cx8jzq>
Feedback-ID: ifa6e4810:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 00D1E78043A; Fri, 25 Dec 2026 11:34:14 -0500 (EST)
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
X-ThreadId: AHE0I6mPz_AR
Date: Fri, 25 Dec 2026 11:33:54 -0500
From: "Chuck Lever" <cel@kernel.org>
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: "Jeff Layton" <jlayton@kernel.org>, NeilBrown <neil@brown.name>,
 "Olga Kornievskaia" <okorniev@redhat.com>, "Dai Ngo" <Dai.Ngo@oracle.com>,
 "Tom Talpey" <tom@talpey.com>, linux-nfs@vger.kernel.org
Message-Id: <1b2051b2-3af5-4460-8137-080cd1322889@app.fastmail.com>
In-Reply-To: <20261225003326.DD162C92FC@bambi.snowrabbit.org>
References: <20261224050408.5033-1-zakinko@snowrabbit.org>
 <179812464404.1482525.11778674611717648771.b4-ty@b4>
 <20261225003326.DD162C92FC@bambi.snowrabbit.org>
Subject: Re: [PATCH] nfsd: read a crossed READDIR entry as its own export's user
Content-Type: text/plain
Content-Transfer-Encoding: 7bit


On Thu, Dec 24, 2026, at 7:33 PM, Showta Ishizaki wrote:
> On Thu, 24 Dec 2026, Chuck Lever wrote:
>> Applied to nfsd-testing, thanks!
>
> Thank you for taking it, and for improving the comment.
>
> sashiko noted that this switches users for every mount point that is
> crossed, even if both exports map the client to the same user.  I tried a
> patch that compares the squash options first.  A listing that crosses 200
> mount points then calls nfsd_setuser() 200 times less, but as far as I
> could measure that saves only some tens of microseconds, and the
> comparison would have to be kept in step with nfsd_setuser().
>
> So I would leave it as it is, but I can send the patch if you would like
> to have it.

I can't think of a deployment scenario where the performance of such
a directory sweep would matter. Until we have a specific report of an
issue, I'm leaving it.

By the way, I was experimenting with a Lean analysis of READDIR just
a few days ago and found the same cross-mount issue. Thanks for
addressing it.


-- 
Chuck Lever
