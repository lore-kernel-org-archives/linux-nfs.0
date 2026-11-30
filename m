Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796065103;
	b=yTbmw0dfvE+dtK2heV7W63KzQCiBKZ7yK5PNdz8QHw0LGs0DedOqNnA5682ntUDkANy9
	 IgrMQZlR+ZjVIqEVr+yy6/5NOcwc43e4S/cMwc8FOfqkP2vc6QYxxGqLtk+cC0qqs1kMz
	 u2sWVrz2UOLQ6pMlArF/b/qiJbJaBS673F0c+eOlFv47l3Y2F0K502yIon+WpyG4qedWB
	 XIMHHMOyzzV2TDvlBUsDh+dSFje3zlLp/c0tEqSpdUkaAj9ltJgI6ZzuHTWTPnMNNKbpm
	 vtWzfAEeRRZDZdhXxRx3nW8/94CEKl3fv7JZXZwSFYpT1r2lTLUPDDIngrr6g/qQlKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796065103;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=napvCsGBoYJ5gnyfQHhuMwOuWv+awOx/rKEZ7rp+7aw=;
	b=pOtFWwlVEklsooqDqmaCmjKYKX49S4y5bmmb5L1BOJI/fBWMkRheTEQJT2OPlw+I7bti
	 QCadNhOBvbBLUBKcfj2Q39l/p5BXWEhsZo6p+o6m032TniUzui2gs9HGlcoqTRWI7sVtB
	 AlPu5J0ZWCpWBAzsPDSwfG8nBJz9UU6wg/glgjha01A0fCdOgU1DpRnEOCYvxZ0v8wVZI
	 e8M2QkjEdqTiew3+Yxq5guYkM3Rf+l3DZnEvIfAZcOUkNl6J1zRcTQ5yw6QmHbr8kXEJ7
	 fNMWZ9LczrrgRWWduCgIMvjnBWGH6Sggyqq8qUNf/Go0+TNFAHFWhhMCKFgPQWnzfiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oLrSLKdm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE461606A327;
	Mon, 30 Nov 2026 18:58:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oLrSLKdm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AC841F00898;
	Mon, 30 Nov 2026 18:58:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796065103;
	bh=napvCsGBoYJ5gnyfQHhuMwOuWv+awOx/rKEZ7rp+7aw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oLrSLKdmgGzdbb4P2YmFBF516JihOTsL/+6VK1ATwVFV9K58ygrZ/r1ySA4iYyLBx
	 auLAE3I50/CJj9e3Dd7s7C5xWNnY7EbG44cjwd0A4LjzhkKQmyhXv0nfdIim2qSNH2
	 PMcEHhod/UF9/R2dU9mGAf4hHlCHnkS0YfkS3oBLMCsegTxAZ+t80FhDUeLD+N1B7j
	 KTOnAg78+ZuuAt7MjHhJalGfEkUDOKiHDm9acNGBpTBEP+7Bq01b3rhfF5zjJuQM1i
	 IcJejp8d0LdQwgPWUULAyPVLueqiuMezBUJx66QxvHHJNPi+XdQ0+XqxCEdAHOIL2g
	 l4qAD8hDnmV5g==
From: Chuck Lever <cel@kernel.org>
To: Jeff Layton <jlayton@kernel.org>,
	linux-nfs@vger.kernel.org,
	Piyus Kedia <piyus@iiitd.ac.in>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: Re: [PATCH v2 0/3] SUNRPC: do not touch a transport after publishing it
Date: Mon, 30 Nov 2026 13:58:19 -0500
Message-ID: <179606508972.2619945.10816531762242084101.b4-ty@b4>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261129175041.1907678-1-piyus@iiitd.ac.in>
References: <20261129175041.1907678-1-piyus@iiitd.ac.in>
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

On Sun, 29 Nov 2026 23:20:38 +0530, Piyus Kedia wrote:
> Chuck, thanks for the review.  v1 was one patch; this is the three you
> asked for.
> 
> Patch 1 is the svc_addsock() fix from v1, with the Fixes: tag corrected
> to b41b66d63c73, the paragraph about ed2849d3ecfa dropped, and the
> comment cut to one line.
> 
> [...]

Applied to nfsd-testing, thanks!

[1/3] SUNRPC: name a listener socket before publishing its transport
      commit: 4531097ef00549077d1a01ce459977d8bd7d6b41
[2/3] SUNRPC: read a new listener's port before publishing its transport
      commit: 80d32f77aefeae97d767a39b14042f6907093666
[3/3] SUNRPC: refuse a stream socket that is not listening
      commit: 1fb2b0382642cb452f7b717e6faadaa1300fa20c

--
Chuck Lever

