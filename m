Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798311829;
	b=Lthc8pLYl0mH44fJwNl6rrDIqZGoGw4WFgszrXkTzZeCVT48xTUW5ut3Y264S4yjo1WN
	 0ymgeD0pIbS3hdu6faj/CkXOtOWSjnwDKQtM9yxypB9n1LkQwUZhzUVHv67XTbJH1uUN2
	 9LF1t//CG9gvKng7fRgGf6jEsIfcJ7t+Fl2u+bN+WlVgjBq+ITPiQUb/It4n12U+hDOqs
	 3W+MQY9G4sylwOENYVo90ZIVy1awmcfI9njDtYfJf/fEns0fhyXJ/c74a0yBgKx8QMyqk
	 vXnD0QA8d9QET/sPKCbw19A//b3QMHoJ6NREfgkueanodgeRomdTqx6dJZqTbKW/FsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798311829;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=8nhGmh021wgAKPCH8CBY0qxbhnvSNFNI0ObJg3u9Y9Y=;
	b=3AF8CGVef1Pqhku56G5tQx5vHiulvkCvG+zN7zKZsU2QuJeWVi5RNJbbqHAz8klaqkda
	 tQlOg6sxdrjWLvqR6WcXsbi8V3m/j/8VVXVgIzU0zdzNDJPSU6ZgvXyMARTkkpdtaDzJ+
	 fo67OJDFaAAQL1dvHzyESKCPZm51ePxiZmSr5BLpMBrGmFPFvuzJiQpJDV+TFF3VteTeJ
	 /qo/EZ0I0wUoU021Nxz/s0ayz5SyU14Y0Nq3CcXAmXbQsfSJ2thxfEIyMOrLeAg8tY44W
	 T80Fzj3BGQ5SOHeQfFN8HydrxcSVhdwZOhD9z30jxfL0hZ1TTxhdRwYdNL3lFFEFBsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=dZEmtt4v;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C58C7606A31A
	for <linux-nfs@vger.kernel.org>; Sat, 26 Dec 2026 19:03:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C58C7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=dZEmtt4v
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id 50ECFC9336; Sun, 27 Dec 2026 04:03:46 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798311826;
	bh=qpZnulyx3R3ZRlhRoFKy+JnaEjElaKFUkFAXX1ujK+A=;
	h=From:To:Cc:Subject:Date:From;
	b=dZEmtt4vfRLdp9e5qO5AgyNp2T4qSiiJDPzSIIoDBNj3a6ngcUeszd7lt7nvDvONa
	 GYCVVCPQTFuEpiNf51NqDLzq29ks5fjkorwXGBQcDgOjvZJwoSjOJsMN1AvUULOmg+
	 6IpjPNIH7PtO+8p951wT7e410wl82iEuK87zuYEXC9oqEUWCEpxKQPyqLmC3MvzKG1
	 b6qjuh8cj9eTnr2q2CD1cRPwtysWlCPBkukyaQrOcp72I9++3TDMofzexRmcsSNinh
	 /Y9C8YOOYgy0HM5UYo4C6a/1+aRBQQlTBfmtdb+6XAimqQS1AHYGHmjU9aLBhvhU/s
	 8xhQG+o/LdpJA==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: trondmy@kernel.org,
	anna@kernel.org
Cc: linux-nfs@vger.kernel.org,
	zakinko@snowrabbit.org
Subject: [PATCH v3] NFSv4: do not cut a numeric owner down to 32 bits
Date: Sun, 27 Dec 2026 04:03:46 +0900
Message-ID: <20261226190346.27592-1-zakinko@snowrabbit.org>
X-Mailer: git-send-email 2.56.1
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

nfs_map_string_to_numeric() parses an owner or group that the server sent
as a number into an unsigned long and stores that in a __u32.  On a 64-bit
machine "4294967296" becomes 0, so a file whose owner cannot be a valid uid
shows up as root's.  The flexfiles layout driver decodes the uid and gid
for its data servers with the same function, and would use 0 there.

It also takes only strings of up to 15 characters, and reads one with a
leading zero as octal or hexadecimal.  What it does not take goes to
nfsidmap, which reads numbers with strtol() and cuts them down in the same
way.  So "04294967296", " 4294967296" and "4294967296x" are root as well.

Read all the digits, as a decimal number.  RFC 8881 section 5.9 has no
leading zeros there, but nfsd and nfsidmap accept them, as decimal too.
Do not ask the idmapper about a number that does not fit, or is negative,
not even if strtol() would have to skip something to find that number.

There is no local id for such an owner, so use -2, as nfs_fhget() does for
an owner that it does not know.  If the mapping just failed, a file that
the client has seen before would keep its old owner, which may be root.
The same goes for the other ids that are not valid here: 4294967295, and
in a container those that its user namespace does not have.

A name with a domain still goes to the idmapper, as a user can be called
"4294967296@example.com".  If there is none, only nfsidmap itself can
refuse the number.

Fixes: 5cf36cfdc8ca ("NFSv4: If the server sends us a numeric uid/gid then accept it")
Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
Changes since v2:
 - refuse the number also if nfsidmap would have to skip something to find
   it; sashiko pointed out that a NUL, a plus sign or a blank was enough to
   get past v2
 - use -2 for such an owner instead of leaving the old one in place

Changes since v1:
 - read numbers of any length, as decimal, and refuse negative ones here
   too; sashiko pointed out that these still went to nfsidmap
 - run the flexfiles part

v2: https://lore.kernel.org/all/20261225002850.26303-1-zakinko@snowrabbit.org/
v1: https://lore.kernel.org/all/20261224050408.8586-1-zakinko@snowrabbit.org/

nfsd cannot send such owners, so I put a small proxy in between that
changes the string in the reply.  Without the patch, stat showed
"4294967296", "04294967296", "+4294967296", " 4294967296", "4294967296x"
and ":4294967296" as root's, and "-4294967295x" as uid 1.  With it they
are all 4294967294.  "1000", also with a plus sign, a blank, a newline or
a NUL, is still 1000, and names are looked up as before.

When the owner of a file that the client has open changes from 1000 to
4294967295 or -1, stat used to go on showing 1000.  With v2 that would have
been so for 4294967296 as well.  Now it shows 4294967294 for all of them.

With 4294967296 in a flexfiles layout, the client used to write through
the data server.  Now it refuses the layout and writes through the MDS.

For "4294967296@x" the nfs-utils patch that I sent on the same day as v1
is still needed.

 fs/nfs/flexfilelayout/flexfilelayout.c |  2 +-
 fs/nfs/nfs4idmap.c                     | 63 ++++++++++++++++++++------
 2 files changed, 51 insertions(+), 14 deletions(-)

diff --git a/fs/nfs/flexfilelayout/flexfilelayout.c b/fs/nfs/flexfilelayout/flexfilelayout.c
index 5c2897373..7d0e857d3 100644
--- a/fs/nfs/flexfilelayout/flexfilelayout.c
+++ b/fs/nfs/flexfilelayout/flexfilelayout.c
@@ -159,7 +159,7 @@ decode_name(struct xdr_stream *xdr, u32 *id)
 	if (unlikely(!p))
 		return -ENOBUFS;
 
-	if (!nfs_map_string_to_numeric((char *)p, len, id))
+	if (nfs_map_string_to_numeric((char *)p, len, id))
 		return -EINVAL;
 
 	return 0;
diff --git a/fs/nfs/nfs4idmap.c b/fs/nfs/nfs4idmap.c
index bc397110d..de94a3034 100644
--- a/fs/nfs/nfs4idmap.c
+++ b/fs/nfs/nfs4idmap.c
@@ -33,6 +33,7 @@
  *  NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE OF THIS
  *  SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.
  */
+#include <linux/ctype.h>
 #include <linux/types.h>
 #include <linux/parser.h>
 #include <linux/fs.h>
@@ -162,19 +163,42 @@ void nfs_fattr_map_and_free_names(struct nfs_server *server, struct nfs_fattr *f
 		nfs_fattr_free_group_name(fattr);
 }
 
+/*
+ * A numeric owner is decimal (RFC 8881 5.9); accept leading zeros as well.
+ * Returns -EINVAL if @name is for the idmapper to look up, and -ERANGE if it
+ * has a number that is no 32-bit id.  nfsidmap could make another id of that:
+ * it skips colons and then uses strtol(), which skips blanks, takes a sign
+ * and stops at the first other character.
+ */
 int nfs_map_string_to_numeric(const char *name, size_t namelen, __u32 *res)
 {
-	unsigned long val;
-	char buf[16];
+	const char *p = name, *digits, *end;
+	bool negative;
+	u64 val = 0;
+
+	/* The idmapper does not see what follows a NUL. */
+	end = name + strnlen(name, namelen);
+	if (memchr(name, '@', end - name))
+		return -EINVAL;
 
-	if (memchr(name, '@', namelen) != NULL || namelen >= sizeof(buf))
-		return 0;
-	memcpy(buf, name, namelen);
-	buf[namelen] = '\0';
-	if (kstrtoul(buf, 0, &val) != 0)
-		return 0;
+	while (p < end && (*p == ':' || isspace(*p)))
+		p++;
+	negative = p < end && *p == '-';
+	if (p < end && (*p == '-' || *p == '+'))
+		p++;
+	for (digits = p; p < end && isdigit(*p); p++) {
+		/* Once it is too large, more digits do not matter. */
+		if (val <= U32_MAX)
+			val = val * 10 + (*p - '0');
+	}
+	if (p == digits)
+		return -EINVAL;
+	if (negative || val > U32_MAX)
+		return -ERANGE;
+	if (digits != name || p != end)
+		return -EINVAL;
 	*res = val;
-	return 1;
+	return 0;
 }
 EXPORT_SYMBOL_GPL(nfs_map_string_to_numeric);
 
@@ -733,9 +757,10 @@ int nfs_map_name_to_uid(const struct nfs_server *server, const char *name, size_
 {
 	struct idmap *idmap = server->nfs_client->cl_idmap;
 	__u32 id = -1;
-	int ret = 0;
+	int ret;
 
-	if (!nfs_map_string_to_numeric(name, namelen, &id))
+	ret = nfs_map_string_to_numeric(name, namelen, &id);
+	if (ret == -EINVAL)
 		ret = nfs_idmap_lookup_id(name, namelen, "uid", &id, idmap);
 	if (ret == 0) {
 		*uid = make_kuid(idmap_userns(idmap), id);
@@ -743,6 +768,12 @@ int nfs_map_name_to_uid(const struct nfs_server *server, const char *name, size_
 			ret = -ERANGE;
 	}
 	trace_nfs4_map_name_to_uid(name, namelen, id, ret);
+
+	/* As in nfs_fhget(); otherwise a known file keeps its old owner. */
+	if (ret == -ERANGE) {
+		*uid = make_kuid(&init_user_ns, -2);
+		ret = 0;
+	}
 	return ret;
 }
 
@@ -750,9 +781,10 @@ int nfs_map_group_to_gid(const struct nfs_server *server, const char *name, size
 {
 	struct idmap *idmap = server->nfs_client->cl_idmap;
 	__u32 id = -1;
-	int ret = 0;
+	int ret;
 
-	if (!nfs_map_string_to_numeric(name, namelen, &id))
+	ret = nfs_map_string_to_numeric(name, namelen, &id);
+	if (ret == -EINVAL)
 		ret = nfs_idmap_lookup_id(name, namelen, "gid", &id, idmap);
 	if (ret == 0) {
 		*gid = make_kgid(idmap_userns(idmap), id);
@@ -760,6 +792,11 @@ int nfs_map_group_to_gid(const struct nfs_server *server, const char *name, size
 			ret = -ERANGE;
 	}
 	trace_nfs4_map_group_to_gid(name, namelen, id, ret);
+
+	if (ret == -ERANGE) {
+		*gid = make_kgid(&init_user_ns, -2);
+		ret = 0;
+	}
 	return ret;
 }
 
-- 
2.54.0 (Apple Git-157)

