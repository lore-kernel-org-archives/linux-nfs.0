Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797143456;
	b=ZM2/6RvxqN8F2ZLTYTUKmRGcKJ5XbQsrhF1P73FJAp5OoC/ilCHx45YBVXkqBPQNu+B5
	 KV65YKUph/LE5owr91WFvzF9KUUMYfIH/oceuScNEjyNf2/wWZqPuv4kANahP646O7eGW
	 0VYD1SA3djAj7fT+wRuEv7p93SMnEXjX+Sk7/zy4qhcGM0oMvQZYhhksBPXOUKnKLAaJV
	 G+jP5RIb93dKeHRpzpBJbvUReYQwtUVXjOc0FaUozSsVa0Lqir8LiHBhlffHiY0MoGPJx
	 SlwNrkhVrY7tRJDIyFGL8iery4WcD33Fo3lgj9n2i0acacQeLd5Aih/BwmWxjQAMe4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797143456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3nNk40L19PatpEpZ0/i3/bG1Gm6QPQVqQB77B9HFj2Y=;
	b=dG+vYkggbUCIFbErT28wNrimGXh9xc0iHoWDfMicMGysHzCJNjyKB2SxUyCTjEWqAkGM
	 8Et/o9eETMuJBMdlWTuCTH9N6cPFfUvY0oVy3xX/Sjnkwkx4W4TAlSM27Vp4sErd2jie7
	 aYPLU3A5HSZ/KpBA7S1lfxOn76FgLA++GstH0B7cVrpj61SzDtXc1mJa91FZZdhAu7RUB
	 6DOoVEymZCf6McUSqjKmgolIojiFEpnRwbQLo8FtiXbvXk2EDZUcrqdQNLH5Wp+36NcrL
	 zW1F0PWZKPPuxJhgaNQuTULKWj/gXBcxjVkzYoBno//zAQij+LhnZ0fpbYmkTFvETqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iqieGOzE;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 791E8606A327
	for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 06:30:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 791E8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=iqieGOzE
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-91e7fc8265aso28464976d6.0
        for <linux-nfs@vger.kernel.org>; Sat, 12 Dec 2026 22:30:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797143455; x=1797748255; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3nNk40L19PatpEpZ0/i3/bG1Gm6QPQVqQB77B9HFj2Y=;
        b=iqieGOzETXpWIIyedxVNYMuJs40p90l0DR/H3EYLzH9yu0T8D3o0Cp0OSTwTl47Yqc
         viW/ZojpYmdb26Pn2wuvOenitfSS6TSfXIAsIwxTTbrzP9sG+PcBgPyXo5NnPfdmwov4
         8vy+UhvqrREe6LeV1pCN68K0700/6irf4O+4tmBqeztr5pIK8NcQ47NSgJQs4RkKbxpf
         zdf42c8WjKElJh6qCAXvQPgd3ihZL4nQ3x5GQXCT34q5MVrTXZ96hHLJ5JsBHeKiM6bM
         9RWaDNhV4FCq3H0AY5nJ3ZRGOsbs7jZl/mnv5blQ6lb4sVCAdIK0KJ6TsRUyR0YRi5pV
         W8Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797143455; x=1797748255;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3nNk40L19PatpEpZ0/i3/bG1Gm6QPQVqQB77B9HFj2Y=;
        b=OkVcYJcQSHqsB/4OFjGxUy2BmSiH6rz0Tr/qdrABxK29h1jhdfPxIIcrUBhq4x7tIl
         R8OjADylrjrztfRn7ONLb/dBfJ+nAeySZZ+v+PD3oIwkPrqtXwPe5taeCpXiq3llYC8g
         azRzfFfF6+DJiUNwkuiQry0dqPosUAIJVEc1U2jtHabWkUGCdxtVn2y4N1sHry9LhfFN
         t1pTHIDffWCt29+S7D+GKDy3CwTI0HHBPXkD4hxvsDUDYrCJaSRtCt3bzNe0QU/hcR0L
         3EGahLPk9c2YbkyQv0M2uYG1Jt8hmNU9zWqn2Q1ohmc8LikDrEsaupg5WYRIaVwxvT/Q
         OrJg==
X-Forwarded-Encrypted: i=1; AL+hErHYFcern12YTxXWGAvSKNsFXp4HRgWvUQO97Yxlgzpp42qSMYfTuGsDm/RsiKDYZlwklf7sXr7kb64=@vger.kernel.org
X-Gm-Message-State: APuU4Z+rjdunPn+TGWdx15B2w0v7hmNRiRFOFbl1NmblycufHJxtPdI9
	Go+iS5U2aqgGipHeCOG4bRfXsBBrsq5p/KrnudFq3ZEViB/VUvd827YsDQF16ZpMals=
X-Gm-Gg: AZFdTZdt5Tr/BHCOcHA4X280S24C/flTVLt5LXv+7ZEdLOPZnqAlJKDTb+2TzTXQOcZ
	eQDPzFi0CCaOooIZQ+De5BPAM2bkFG6luEMjLwhUkuIjAE1GVnkg+C+XUV06TKNglwaJxZ24b1p
	V186mCDuUw88xWgRUncC+YVXFk0xxkBEWoYd6VtTIQwXhNnnz0NBtrkbT2iXNPO8CgQakoNnppO
	QtcnqtqkfkuHzXCepEkkp9Fc8F01PyrC0iNDC+PEUCIy92Cgc66i8SAfIaPLn0x29Z6tQJgFIT6
	GJmS6T+nwBfTwkRgcpzXKRzfbxotwBZ7uFI20MNxXQh4MOwpktwJKRXhbzoPcZkMfAes+KvLYXT
	Ocgx1Ufwmznh0wUvtnIdoc1xxAS1bwUGXWhYviTUu0lsz3fY2AxZHyQ+yF0jYgH9848Jw2mPWje
	JaJ/BD6vNsV8gyJbl/SZIKQp35tBZOw8HSISFFNYsEzf3AL5/6dXuQaEVdKAT4YlpxGs/MC2Zpj
	+pSZhKLaFPf8nBD9KirzerrB8ooGsOPTulGw8meQAM8BfdWvNqFKPg+9UiemmKuqE9TuVAcoNUl
	09LeV7YDnjSkgy7wVu8O5bODvvzpnNgK/I+2H42/CdH9E5KmTqUeErreZJnJdBEPYxzV0cosY73
	4EQQxI1IvvYjzt97V3z49UDQ=
X-Received: by 2002:a05:620a:25cd:b0:949:5e26:e92c with SMTP id af79cd13be357-94afdf4e24dmr625730085a.72.1797143455410;
        Sat, 12 Dec 2026 22:30:55 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:296d:bead:b9ad:301b])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c27323233sm83081485a.21.2026.12.12.22.30.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 22:30:55 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] NFSD: Remove stale default ACL on NFSv4 ACL replacement
Date: Sun, 13 Dec 2026 01:30:53 -0500
Message-ID: <20261213063053.29611-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Andrew Stellman <astellman@stellman-greene.com>

posix_state_to_acl() returns NULL as the default ACL when a directory's
NFSv4 ACL has no inheritable ACEs. nfsd_setattr() skips the default ACL
in this case, leaving the old default ACL on the directory. Return an
empty default ACL instead, which nfsd_setattr() already treats as a
request to remove the default ACL. From reading the code, this also
affects CREATE with an ACL, although that case wasn't tested.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: c0cbe70742f4 ("NFSD: add posix ACLs to struct nfsd_attrs")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on nfsd-next 73e7992fe523 in arm64 QEMU with KASAN: nfs4_setfacl
over NFSv4.2 left the old default ACL before the fix, not after.

A reproducer is available on request.

 fs/nfsd/nfs4acl.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/fs/nfsd/nfs4acl.c b/fs/nfsd/nfs4acl.c
index 94f6ad381ebe..548ada12bd80 100644
--- a/fs/nfsd/nfs4acl.c
+++ b/fs/nfsd/nfs4acl.c
@@ -503,12 +503,15 @@ posix_state_to_acl(struct posix_acl_state *state, unsigned int flags)
 	int i;
 
 	/*
-	 * ACLs with no ACEs are treated differently in the inheritable
-	 * and effective cases: when there are no inheritable ACEs,
-	 * calls ->set_acl with a NULL ACL structure.
+	 * An empty default ACL removes a directory's existing default ACL.
+	 * A regular file has no default ACL to remove.
 	 */
-	if (!state->valid && (flags & NFS4_ACL_TYPE_DEFAULT))
-		return NULL;
+	if (!state->valid && (flags & NFS4_ACL_TYPE_DEFAULT)) {
+		if (!(flags & NFS4_ACL_DIR))
+			return NULL;
+		pacl = posix_acl_alloc(0, GFP_KERNEL);
+		return pacl ? pacl : ERR_PTR(-ENOMEM);
+	}
 
 	/*
 	 * When there are no effective ACEs, the following will end
-- 
2.53.0

