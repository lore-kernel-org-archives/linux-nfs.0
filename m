Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319308;
	b=Q3C6/cVgsOvm/7WLK7K597tAr1NDXW6UBKfu+s2Foi7JZ19tE/WKle585Ew5wHoT2poz
	 Qr0vXVFMxsklhMkTMXwjzjFa5SSn0xj4zLAJK1mpXI4VYPTe+vlLRBrKNwYAiVzrsrDgZ
	 Gs2N/7Ll0TPgfIur6dcqArYe2zFH1wiM4Y93YmNMS7AspYVGyfrDJpKyMR/aPjZNkRaSY
	 0MFStSKIBeUjmah+QiGhMWkvg1kc97Ol8mnZexQYLjR6Z1iLmQWP/yG1d6EFNJuk8mgLp
	 zkJVRtnyArDST1C8UMREdY+2ftcoGn3cYJMEsnpx4sN15kD8PGQKjNwy8xd9NrMIGwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319308;
	h=Received:DKIM-Signature:Received:From:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Message-ID:In-Reply-To:References:
	 Subject:X-Bugzilla-Product:X-Bugzilla-Component:X-Mailer;
	bh=PiiZe7P12mNFjmBaaU4+IrxxB3Rubxmqo70Ggk0oaZI=;
	b=OyxQqu2pnlYO0yRsvaIQ+XIWX20ug9s0NSok4QM6Vs+9mzYsIJNiHm66vnekGm7cnl/6
	 SbNKyI9HUwT0jCZwW2HNMJFtIRSpX18MStWxEJkWN5uqiCHdtpSuSluiWWiFCR3BcBshD
	 1ujZVp5pcUgesKBzIMD8mo9z0iln7f/TVWERfgFIaCu/T1cqxIK/Fux1vsGcpIHk3LRd0
	 vRvJy1doZhNETkvk4WPgaKyZ50T5EImVMwvFSFYd4vwA6E9BIGyjB3JnMQDnXCXO4nqau
	 iajs5Ysh1+U7Tw7voHKIi7uSclotSzY6nBaEfT8OBBxHMJApHUdSJcG0HA6HBolNH8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SM+yYyrj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C7F5606A322
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 17:35:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SM+yYyrj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05AEF1F00896;
	Thu,  3 Dec 2026 17:35:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796319308;
	bh=PiiZe7P12mNFjmBaaU4+IrxxB3Rubxmqo70Ggk0oaZI=;
	h=From:Date:To:In-Reply-To:References:Subject;
	b=SM+yYyrjXeJ8uXXdIvvQeJvmw6i4LAbtSre3d1RmQ70qVBkZp+YdGhrwScK+6a1Cy
	 uSEpLm8uUe8OKJdlpqGyDocSiTpAh0Pl6kAyD+4QO6vmCcv8tbBz6EXWpaQwR3Ah+k
	 06HFA+CF9yL3peq9CMEldaLbu447wXpeKjOidjFo7mBvN8Ynx1IL0RJ4OL38J2ws8j
	 DDSTdpIglXnLKlB6VtFpUhP5hZlLBR6HIW6gCjhj6dSB93m9RS18EXztW5TorPvDO9
	 evDGF1Ao88ySSGml2sVsprxKBJoL01g+R6I71HRhvv+QiYLek+dGcWKJy2B072uNGz
	 cNs670d5rk1Cw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D6495380DBF7;
	Thu,  3 Dec 2026 17:35:07 +0000 (UTC)
From: Jeff Layton via Bugspray Bot <bugbot@kernel.org>
Date: Thu, 03 Dec 2026 17:35:07 +0000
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
Content-Transfer-Encoding: 7bit
To: linux-nfs@vger.kernel.org, trondmy@kernel.org, jlayton@kernel.org, 
 anna@kernel.org, cel@kernel.org
Message-ID: <20261203-b221788c4-c27f8064c6ff@bugzilla.kernel.org>
In-Reply-To: <20261203-b221788c0-8b47dbb925d2@bugzilla.kernel.org>
References: <20261203-b221788c0-8b47dbb925d2@bugzilla.kernel.org>
Subject: Re: NFSDv3 alone can't export btrfs dirs: mount.nfs: mount(2):
 Stale file handle
X-Bugzilla-Product: File System
X-Bugzilla-Component: NFSD
X-Mailer: bugspray 0.1-dev

Jeff Layton writes via Kernel.org Bugzilla:

A bisect wouldn't have helped. This bug goes back to 2007. See the patch here:

https://lore.kernel.org/linux-nfs/20261203-nfsd-nov4-export-parse-v1-1-f470e22a8cfb@kernel.org/

View: https://bugzilla.kernel.org/show_bug.cgi?id=221788#c4
You can reply to this message to join the discussion.
-- 
Deet-doot-dot, I am a bot.
Kernel.org Bugzilla (bugspray 0.1-dev)

