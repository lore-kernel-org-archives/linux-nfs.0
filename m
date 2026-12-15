Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348349;
	b=iPlmbWCPDeRDKTZrlRt34qVwxmqlhfsLC9kYJM4JAOSOvTOuWP+iqrUx3TJekJXR+AiL
	 qp65wQmuF3O/f45CEbbb+zfm1Lyh3XoUvitiywjFaD2vj8VLgc1BagI3IDUd+cCYkteUY
	 abucUMG0k2C8+2Ey6uPOfeMuU8rRe2QGZFjPV9xxepGavg7Do+MvPxr2uiQSaDbUWpeaM
	 n1wNJ6cTZL/449cZ79HVdtZqteaMJQ1JYSI9+ZvcfvpoonZxhzi3BZWRVQu2q+iqoCFSp
	 53coeWAFDjbNZc+SilYzVeOAkIOuNnuhhyiQVj+yL5uwdKb+VHHFMyTJsAEu5obth0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348349;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wPd+K8/sQjaUDHrnVS2E9Rf47jpnmFSgtD8PnGvqIDQ=;
	b=W57xrm9UmO/5svCSJEFQsfGzrc5aegoDali8KPdmYxb0HwjdkPwr7uDhEj0rvQqDNwsS
	 SLGOPitPLdMRjpOuIL13iU4SQ1oF8ok3Kwl2jNY9v553bDe+DjfSGaSMxSS0VXGNCkykd
	 +pUHpvpHRdCdrSs5qrYXFbArRKCg/PpsLkrzOVTwmOwhaBJH2z4P4Mzk9cFi3QFuqIhlt
	 LmIUVYG6rqWXoMiAShFIesJrsWtWxkZ7075rjUVBkb0mEXZ4Bb1B6M5+2E4W1tqpkf7t2
	 l8LgD1f0xFWFeESlTd0D8mbNiOASU8smDVm+Cn1WNdkRgmCkpmNTlPd5B4yzpkssQaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QM+u+txH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68DD8606A31D
	for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 15:25:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QM+u+txH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EC341F00936;
	Tue, 15 Dec 2026 15:25:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348349;
	bh=wPd+K8/sQjaUDHrnVS2E9Rf47jpnmFSgtD8PnGvqIDQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QM+u+txHoSNHvHIEmDcVPdanQgE4RwfFwfNWH88Jcg0GpRuw1ngH4OFnqDXYvMTh7
	 j/dIHfnsm0lnHClaEwNWGdRJjVbd6uyPCP6htEawDiuuuPzvXomv4XadzGN0ytUji4
	 Tao5Mbt7Nw/ivtGvF6N0+rlgYFs2chWVmIGZM7igSj3Z8e6HuksTRzxfyg77EJcgYc
	 3yUs4iVw8nvKMPHvHxGXgkWjMDATKEgmVFIiLJR2Gz9BSKwyw7XVqtlY7FftsIitIc
	 MsZpiAHIbpkiL7zIHG/vAnEeja1lpVbA2zE7lHzsBSS7gwM1QviJPhttpj537sgqQk
	 ID5ite3woY43A==
From: Chuck Lever <cel@kernel.org>
To: Jeff Layton <jlayton@kernel.org>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	Qiliang Yuan <qiliang.yuan@linux.dev>
Cc: linux-nfs@vger.kernel.org
Subject: Re: [PATCH 0/2] Speed up starting and stopping nfsd
Date: Tue, 15 Dec 2026 10:25:45 -0500
Message-ID: <179734832286.85558.9784770958472787974.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261214-feat-nfsd-cld-poll-v1-0-47bb07a86638@linux.dev>
References: <20261214-feat-nfsd-cld-poll-v1-0-47bb07a86638@linux.dev>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Mon, 14 Dec 2026 21:20:09 -0500, Qiliang Yuan wrote:
> Starting nfsd sleeps 100 ms while it waits for nfsdcld to open its pipe,
> and stopping it waits for the RCU barriers of destroying the file cache
> slab caches. Together they take more than half of a start and stop
> cycle, which runs for every network namespace that serves NFS.
> 
> Patch 1 polls for nfsdcld every 10 ms instead of every 100 ms. Patch 2
> keeps the file cache slab caches for the life of the module.
> 
> [...]

Applied to nfsd-testing, thanks!

[1/2] NFSD: Poll for nfsdcld every 10 ms when starting client tracking
      commit: c0ac2d62f4e9355e55657770a24bae91d3f6a3ed
[2/2] NFSD: Keep the file cache slab caches for the module lifetime
      commit: 959f772d0364d4890e5b435e904774e0c7b743ed

--
Chuck Lever <cel@kernel.org>
