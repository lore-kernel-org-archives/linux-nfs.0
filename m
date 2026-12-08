Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744085;
	b=Tu7LflWcUPfLCvs/cHkC1Ik5bk7XpCAOf8DBLTPSUrLeAhXSbvHTOTtCA2ZQ/44pRAlL
	 LvcpByI1IcgilGRRu4cmXMUgc0/HFSEcbVf8eXcR+Zoo8cMYp6ZzLaSz15iiFx2s4UIR4
	 +zRBGG3xx7NpFU5bGZ0EBW8YPXaqofNOLaAQqitnVjNPdd4sW0gh58oLU8z9cVaEGLrlF
	 VJnecaZcFlEKur3WXX/VFRcAOlMadot/j1fBG1JNDrZPoveauYXrHvshM9+ztdQflBhkC
	 5R8PHFYLloBDYktkfSmUZE+GFy5TOpbcVRd1XYR5kET/R4kEDlOShOGsidqWZLgSX2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744085;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tdEc/E9VziU1UpdxVfipOMNmYw0bEmdShc/YW0exIvg=;
	b=IaaLrjix2Q24/GSprBw26OTQpb7KeJBy8dCIfQ0pv/JNcXhdTauI51ENq/5BbptnGjZh
	 G0sYAF7SCTyA2OnGALm2uGs9GQJWMAsp2/ljfTYAmFUwfJIin4bnHw+D9RGl84NmjIHLB
	 kxztEZzKChJZeynagy7O3fSHsiNUr5EdP2Kf0Yt9WtTmKii0lWbcv+kCoRNzPhhg1PKh+
	 qvhDhblmkIm9j9cPCRyYmKbXTrnkJCklfXmLjfwK9Itd77zH6pRv8QHA0VJgR+Pc/FQlb
	 m0O8tjn6lyvn3CYwe/ZE/eE/SbtjB5EHoorWgmpSwNXbw8felEDCultGsBT1jKualZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YWzXo6vm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82CF7606A695;
	Tue,  8 Dec 2026 15:34:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YWzXo6vm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E00261F00936;
	Tue,  8 Dec 2026 15:34:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744085;
	bh=tdEc/E9VziU1UpdxVfipOMNmYw0bEmdShc/YW0exIvg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YWzXo6vmPenfrbUb50jdjeaSZrBYTErEPQAjDy0K/TanZPOl4tSuY0QOPFtQGHCnK
	 4hq+nEy3YypSTCkQM7uqk7tDvAW5J6g0Uytj5Mvu/pXh4t9E4AhzL8dMit2e0ATH9c
	 DcyXbQjcVoAeZXWv0Ha8uFGVX+CuE/jbYJmKyPkBpMPrA+cTUZw9HDA42iYPi7AXt+
	 sYRt569AMvxi99KIROnZvjEXOkECGOsLEzsKHsavkOu5kKXXpcZ9nOrI3GBkxkn6hP
	 OqxgwlM7IbpYxLOWudtllJJK2PzudJgl4v/jC9MC/JamLYVbOOhBViCrzYNv2gpPu4
	 0jSvMxQi/X9SQ==
From: Chuck Lever <cel@kernel.org>
To: Jeff Layton <jlayton@kernel.org>,
	Jiwoong Wi <dwdnlzj@gmail.com>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	netdev@vger.kernel.org,
	stable@vger.kernel.org,
	bobtobabz@gmail.com
Subject: Re: [PATCH] SUNRPC: discard RPCSEC_GSS reply placeholders on RPC errors
Date: Tue,  8 Dec 2026 10:34:40 -0500
Message-ID: <179674407394.346311.10687998210364736115.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261208065251.39230-1-dwdnlzj@gmail.com>
References: <20261208065251.39230-1-dwdnlzj@gmail.com>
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

On Tue, 08 Dec 2026 15:52:51 +0900, Jiwoong Wi wrote:
> RPCSEC_GSS DATA replies using integrity or privacy reserve two words
> after accept_stat for the wrapped body length and sequence number. On
> an accepted RPC error, svcauth_gss_prepare_to_wrap() skips wrapping,
> but those words remain in the reply. A client with a valid GSS context
> can receive eight bytes of stale reply-page data after the error.
> Moving accept_stat into the authentication methods removed the old GSS
> truncation, and the later rejection fix put early errors on this path.
> 
> [...]

Applied to nfsd-testing, thanks!

[1/1] SUNRPC: discard RPCSEC_GSS reply placeholders on RPC errors
      commit: d775a0697a0c72e5cec42c0de4054a8b2e65b9e7

--
Chuck Lever <cel@kernel.org>
