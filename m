Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798124667;
	b=MUj5hd9xNNBWWfa7IC8s85OORKBukXxC8h5xJAhWzhUWX7zHEQhvTHJ5z4tsmW4kSoSV
	 j34L8AnHqVjMaV5xlKimIrl1BsfYgIulhlKinBu4hVjRW53Ap8Wvu2YUxBiFcx/N7+yhP
	 xlFE3A+uF2HH1o+i7xvUsADaydmgHyt+O/jrm4AFfm8aHHGeTdjObRxpYD1kH6BVKjV1s
	 hFVb3u/Q84PQxaB6svL0U4pziBzzIvy/x8SbveB8/XAL9nziCTEBpI7HD5vPq/N46RrhD
	 UGW7BOz/6frl3f3qAbv7ey9qucD82xK6W8eM79TGy6HKbpiFH3QhtbxTzQWdoOJ9BDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798124667;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Apa7HlVGHcGGwa7oQUugnfko0RXU0BAfeP3Mco2efUU=;
	b=TEnIKs0RqD2SUtNRhK60zL8nYZD+yFCLrDQ6qC2rjJ9crx99BL4IzIVBCifVDQI+lo3O
	 qv8y4d2NaHvhDNS1uKH0OASL2iw/bkG/Jmk1b+Ozfmj6g5Rb5C9lndlJmOyAwFNxnbRDM
	 LtKoFJwWFnupj5XK47MRh3AJQZU9IHEgF8xS1XOzpJ+lINss3/Vqc4a2QUhkqdLuRUzIJ
	 Y64QTE53QiZWi3nEbgh3/fEOE+oUaOfc6Gu93whIZ8K6nCfkRfxhZgvF9N7OH9I/GfIua
	 tJJpQClohWUt3yADNluFZXRqQeBoO2g7W7OIL5lNeRHJz4s5vqBSXsBPE8rZqXXse9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nwXZF2gT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 686B3606A31A
	for <linux-nfs@vger.kernel.org>; Thu, 24 Dec 2026 15:04:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nwXZF2gT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A1731F000DB;
	Thu, 24 Dec 2026 15:04:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798124667;
	bh=Apa7HlVGHcGGwa7oQUugnfko0RXU0BAfeP3Mco2efUU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nwXZF2gTBez1FD7YGh1GFAYwaeWqAjwp8RQ8XtgKcqEQfBE1266NXt+OlKi4ZZEhv
	 owxz4V+AuVkirPjCw+7d1A+giYHbgqQkHLw4TFDw1uYxAWofBCi5+DM7XNoLC+FV8Y
	 DIiEGtQBWKGKAIIwf462FBH7vWKaa5Vxu5qPOLMmg594tJkYFOobBZIZMC5ADVGfFH
	 ODv/pxnUL9rrEQfoWebAEgi5WyIKQpfuvcNiRqW1qk035wIBwUI7LuGuQbGIgJGCku
	 gJTrZqk3NtpdTZlts91r0esAW4zDmCLkynegHHbAL+ELxENhzeqvZf4jAN70drSAZU
	 HaWVfuO1IV6mA==
From: Chuck Lever <cel@kernel.org>
To: jlayton@kernel.org,
	Showta Ishizaki <zakinko@snowrabbit.org>
Cc: neil@brown.name,
	okorniev@redhat.com,
	Dai.Ngo@oracle.com,
	tom@talpey.com,
	linux-nfs@vger.kernel.org
Subject: Re: [PATCH] nfsd: read a crossed READDIR entry as its own export's user
Date: Thu, 24 Dec 2026 10:04:23 -0500
Message-ID: <179812464404.1482525.11778674611717648771.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261224050408.5033-1-zakinko@snowrabbit.org>
References: <20261224050408.5033-1-zakinko@snowrabbit.org>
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

On Thu, 24 Dec 2026 14:04:08 +0900, Showta Ishizaki wrote:
> When READDIR meets a mount point whose attributes need the mounted
> filesystem, nfsd4_encode_entry4_fattr() crosses into the child export, but
> the attributes are still read as the user that fh_verify() set for the
> directory being listed.  If the two exports squash differently, that is the
> wrong one: with no_root_squash on the parent and root_squash on the child,
> root's READDIR asks as root, and LOOKUP and GETATTR of the same object as
> nobody.
> 
> [...]

Applied to nfsd-testing, thanks!

[1/1] nfsd: read a crossed READDIR entry as its own export's user
      commit: 24aebe23e8bed40b365aa68c626c65e1c23e7e55

--
Chuck Lever <cel@kernel.org>
