Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798058486;
	b=pSPRTpyMFPi2MeEVNOT9E94YpiDMDxfaFvqw3iMs8/u3x9fFCY+9rlfIOxHrf4pK1BS0
	 laaQtgJru3aSwmoViGcrltsgaaiIj8B9h/gi0Soebk4Ej0C1K+WcW04deel5gDQpjmNhx
	 F9JDHJUek9q9oTWrFofzrITo7GzsiuJqmy2MxRVokQZ3WIvckIjOLzc3GBfaLDuz+FbYz
	 jg/p4A4DFjZb7suC06WosmEfEVvxCE1Iq4Nt8o24kgc7tjr/7aeYh3s0odbjEjYnCfO8l
	 XdgCfG4TefWdpzbBwuqc0ENb2xHBJbxQ72SNTYqT/JPESUmX54vkW0GUtnkyvLTbdow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798058486;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=Hlu5wtaOIPbhtdIWKVIzdKEfe7qABgvrra3SolXFh10=;
	b=28VOgocgwlJy+6/OHsYPHKXXYFnM+6V1V2DYIeDRdwUDlyJVKhe557lIcaR54Jlb6rYm
	 C+j/65mlW7V/MevO90eDAL17I/43b++GQZvz11eflKqE9YkCifOS6/K72pYnHLWGkMVFo
	 fj6d6jb/Ly6TJDtBzZSLj1dUYgCUE04oAlnHCPeQzN8vZJr1vyh7QSVRgESjzHsxE5nm9
	 HTB2NVjX6faY+qKzgxAuvR5z02jroWhuAQ8IshfRhhZK/I+2tCmVkn28VAKIBc6G+mAxj
	 xeO737aX86DfL1fV3PtzsJT+Jeaqcn7ETfST0rsbZpbadRGBEi8FJ/cdS4gKjZxhtTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VTe39eSp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 016A5606A333;
	Wed, 23 Dec 2026 20:41:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VTe39eSp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CFE0A1F000DA;
	Wed, 23 Dec 2026 20:41:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798058485;
	bh=Hlu5wtaOIPbhtdIWKVIzdKEfe7qABgvrra3SolXFh10=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=VTe39eSpyNgg6MSirnUO5inPHJVwF2iakjIQWuMsS/dA3G2p/+oXC1dcLijhPa3QH
	 ZRpOiYb4qaaRtz6Dt54Q0R7d7g48rSvjMWY6Bn4j+FKUCZ4xP3wnJXKqAlDx7Mqzdx
	 Hn2jmO+Fgu4Bw9gtYuo2EE3Xt0lA6F+kg4Nn8c9exGGl0rrV+NRXdGdY2Ca1HySrz+
	 o/tyrEtUKdX0YtQbcpwuhFOrjuqTyFrZZvpxem+0hF4jwZ4R3VQLGcxiCg2tl+msvd
	 Uam3E9jEslxWZdMt3LKfi9fiPrW6+9ad8Lst4yfrr5syqJcs0Q9RzB8BT5IiEa+B//
	 iFoE+oyQDLxZw==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id BF281380823D;
	Wed, 23 Dec 2026 20:41:25 +0000 (UTC)
Subject: Re: [GIT PULL] Please pull NFS client changes for Linux 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <3899eef826fc3c1717c5ba1c961c8b4db654aa65.camel@kernel.org>
References: <3899eef826fc3c1717c5ba1c961c8b4db654aa65.camel@kernel.org>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <3899eef826fc3c1717c5ba1c961c8b4db654aa65.camel@kernel.org>
X-PR-Tracked-Remote: git://git.linux-nfs.org/projects/trondmy/linux-nfs.git tags/nfs-for-7.5-1
X-PR-Tracked-Commit-Id: 089be476fb959ce5a348be492fbb8b707e976f7e
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 86d355d34e65da9a2d131bbebaa247b6b049823a
Message-Id: <179805848457.1966832.1917740754674493158.pr-tracker-bot@kernel.org>
Date: Wed, 23 Dec 2026 20:41:24 +0000
To: Trond Myklebust <trondmy@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Linux NFS mailing list <linux-nfs@vger.kernel.org>, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Tue, 22 Dec 2026 15:32:35 -0500:

> git://git.linux-nfs.org/projects/trondmy/linux-nfs.git tags/nfs-for-7.5-1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/86d355d34e65da9a2d131bbebaa247b6b049823a

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
