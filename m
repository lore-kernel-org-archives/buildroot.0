Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A2C8606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 22:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dS2H+rh8;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=CCvexLmo
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4934880DB1;
	Tue, 22 Dec 2026 22:53:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wg0NgUNpihFj; Tue, 22 Dec 2026 22:53:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A0FE48088A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797980001;
	b=iHsPPE0cCVuuqPHOR4IGFwZdqgPS47SrWTnMa/VhB/CweBKb7TIjHiYYfvYhgl9d/292
	 U3s52W8WF6n1SPUsfTxp4OqkCY2rxdKIKYBVp91cxBqJa38avSI42D1nffu2WAGx+T8MZ
	 w6EuUPRjsCm+OS1Q/urSBEVKpljfGBxjR/u9fpNuGX+H0akSD5ueJp34eytYuURocAD3J
	 AC3AW8SMEbM6WaiTgafIEOmwzGYmfjinqhHlZ0ZzESEKKEb+sKonUOns9Wz1wc5l2FiOH
	 ull5gk9EqbAJwUDTnFUEnY0YgNJ1xkI2CJFsDNss3tPTp+L4lpktg0vJS3aE8yus4gQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797980001;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=9eBIrFaTazeVYfNojgM6uYweOBygYcrU2sE11IwQXI8=;
	b=f/ns9Rt80t6LyARtULWw0ir5TbnN2Vx9CD/e+v2ccSdjWbP7B6SoE5V7VXBP2p+psvL8
	 sLOoFHON+ZQWx448rQ0QP1mZLE4OToczLd1wHhRIeLpTQlC7dHbFDx5KYvOfzJWkWhziP
	 DFE8s+4CrW64LRB+kRkGXkrgr4GXCY/QBO/P51aV3/bHv4VrUlvlsdyxM6tk7qIECVvmf
	 FCPSYRJ8QxYiMSTzMbRcYlu6JRVp0wH+z6fQSZY+oaJyUK1H7R6/W4tgq1UXfbTpqciDQ
	 UX8WB5JRgJV13RrLrDgw7oKxs/3IHheJ6tfwKH2neR6ik5CW2Yl+c3hrTsMDSPh+G5w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797980001;
	bh=9eBIrFaTazeVYfNojgM6uYweOBygYcrU2sE11IwQXI8=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dS2H+rh89jZjiLbYQymsRrKJWwDoIGStBfELW7oSSxc9UJYDDN+DgnPO9JikbB58r
	 BU1trfaa7WxkzF+UE/Cgk6Ck+zGUGMf1X4Lh0TGbMmEEVk90OHx3PYrLRyDbe3DtbF
	 E/aCKZxvWhBOWdAGQJaN/rnZBfiFd0JFP94/lP+bDWe0tshxoBfXTvGrOAqK71jSQj
	 /xZFxO+pNraI488ayU+pLuF7phU2R9a5+tApLu5eWAXs/urLh7N8d1toF1yGbqNd6G
	 bBEML23nclP/4W3JE77RKIf+MbPFmshxIns1U9xp3DucMjEh+xDvR8PtId1Vwbd3hk
	 p7po180UTUpwQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id A0FE48088A;
	Tue, 22 Dec 2026 22:53:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 45CBE352
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2D95B60A3F
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9GyKlr4jsMco for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 22:53:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org DCDAD6078F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=62.149.156.71
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.71;
 helo=smtpcmd0871.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=CCvexLmo
Received: from smtpcmd0871.aruba.it (smtpcmd0871.aruba.it [62.149.156.71])
 by smtp3.osuosl.org (Postfix) with ESMTPS id DCDAD6078F
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 22:53:14 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id g8jIxCn8y83fQg8jIxUOYl; Tue, 22 Dec 2026 23:53:12 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797979992; bh=YKfIiseaXQ5YThIcNRwC95IpdFVF1OULpqhlpvEUBbA=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=CCvexLmozHbm20GROsHQzDhCKxXK6fsS1UFlo86J9AESRqpfL40/yArONOCHAOa3e
 bXPqHYDKY4+l+TsPRR7r6wETM6dBs5vzHQPZBRnAg6Q7uvzNJWRq5gpmvH8EW/MtRu
 JqS+cmokFYpgo3E0KoYtRV9zYSgUhedDMgeeRAeslb5qUWSU2m8wBjbg1uHUlXjZks
 +BvH6TkFQcBSLFbXl2LuiYf9xJlLcBHg8FoKc5EqRWIciJv7uQdjBIooNfOIHi2QpB
 sfeN/hkOH0U0rMgVmQuQP6QSWacocEKp0W1G4CEwCUbTCv5lshfRWVv8UMCh1yH3F6
 9Qc7Vt/RVtXKQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Vincent Jardin <vjardin@free.fr>
Cc: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Tue, 22 Dec 2026 23:53:12 +0100
Message-ID: <20261222225312.1490076-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260107174509.2469650-2-vjardin@free.fr>
References: <20260107174509.2469650-2-vjardin@free.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJNTjdVq2VhboqmowAt1zT7vY5FePs/QBE+3mnd/46pdkAPUMVN8PgLWyBRwI9cwWjftEd6ffMCyDqEKGkj29pRXn2cPMD8w+ruXz9SHk6nu0yaob/xm
 MvLwagzO+iFRhthaAvxVtODBCypvKicCQufA7PsevzMhhUHtFMuIAaalaCdPwHKlt3jfpqoF6/7YgyCuLYrQrvdxQwsr3VGUNh9YcdRBzzJ9vz9YhGpQV1Dl
 fdLEjiKt3zGXiV6ETYlrfmrG3umutHttDHajqQUrc96nmGQkhlW2FwrD+NoXGBMG3Gj/lATaw4X8AH0ZB1+ZLA==
Subject: Re: [Buildroot] [PATCH v1 1/1] package/daemonize: new package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vincent,

On 07/01/2026, Vincent Jardin wrote:
> daemonize is a utility for running a command as a Unix daemon.
> It properly detaches from the controlling terminal, sets up a
> clean environment, and handles pid files.

Build tested on top of current master (033496e3b6) with
bootlin-x86-64-musl and bootlin-armv7-glibc: it builds, the tarball
hash matches and /usr/sbin/daemonize is installed. check-package is
happy too. Some remarks though:

> +From: Vincent Jardin <vjardin@free.fr>
> +Date: Tue, 7 Jan 2026 10:00:00 +0100
> +Subject: [PATCH] getopt: fix implicit write() declaration for modern compilers
[...]
> +Signed-off-by: Vincent Jardin <vjardin@free.fr>
> +Upstream: https://github.com/bmc/daemonize/pull/39

PR #39 is not yours, it's from Adrian Bunk, and it has been merged
in the meantime as commit d29dc4ad02f080750597f1fe8e14a667ba43247f.
So the patch should be the upstream commit itself, with its original
author, generated with git format-patch, and:

  Upstream: https://github.com/bmc/daemonize/commit/d29dc4ad02f080750597f1fe8e14a667ba43247f

plus your Signed-off-by. Right now the patch is hand-written (fake
"index 1234567..abcdefg" line, no git header).

> +DAEMONIZE_LICENSE = BSD-3-Clause
> +DAEMONIZE_LICENSE_FILES = LICENSE.md

LICENSE.md says "(Excludes `install.sh` and `getopt.c`.)", and
getopt.c, which is built into the daemonize binary, is in the public
domain according to its header. So I think it should be:

  DAEMONIZE_LICENSE = BSD-3-Clause, Public Domain (getopt.c)

> +	  https://software.clapper.org/daemonize/

Nit: I'd use the GitHub URL, since it's where the tarball comes from,
but it's fine as is.

With the patch reworked as above:

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
