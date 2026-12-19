Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B64B4606A337
	for <buildroot@archiver.kernel.org>; Sat, 19 Dec 2026 10:28:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=kynNh4kW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=QLbJ/Q2Z
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 465C840D15;
	Sat, 19 Dec 2026 10:28:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SuIljQNVylWw; Sat, 19 Dec 2026 10:28:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B539140B21
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797676102;
	b=FAYQ+ro9qvPcl2VKll4UCdjLnTGF3DI1gmweqpCphQmXMli3OHgYwE/dxs8h9rugnZ+F
	 WrmG8vRFf9JdZ9w9e4TWo3do0ZCvcF964hsNYeMXTK0LWD7iV59Q355Z+iVyoDJWxQ5fa
	 OJa02cirORrdxH86oC1Vr7fv6Yq9RhzqK4pIttsVi5LSCRlUQOKWbwW5AXsf2/UE7jDps
	 5i2ukS5M0iImgyNoBFRbCrp0rKSekQ3Gw2DJILU5rQTIiTXa+v0+TAA9wfrwuOnQaVvP6
	 ydckpo7hagW7q9xHWaBOalTnhI8+Nr1PrMZNkGx8hLVX315D1WxTKrrkWHq0gXtXsLg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797676102;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=YsgJ0fQ19w9L5DK79C6JFkF5DWRDSHjr37dlST+x7Ng=;
	b=HyBnG0yC39HDwFdu3KrXB1OArwVqSP0mXqRk9jTNwW50Qg+oazwYw/TShVzcEpCkZMxL
	 iTJ4EUDJcHntqX6qliQ/6sNq6x/y1gFbkRoB5nTnTDJhSOcSV0RL70OURcooWfdoOxnjJ
	 HX4H5UEovabpPaD3Pd4vFu0oJ7080n1Zyr3ljGTA3xBYDZW3ezWVuB8wyY48QkWF1BzYl
	 EgmXo8abb8BfYIsNQ8diZI7Ef+ODOHVa1A0axTOISl8rERevV04T24tdlRBpUaLtBPoYn
	 uxp24beWFHrvUEtGYmaCycnYHnzuS3ylP5rON6qfZzYF9AklzAaESoAO76leh09qxyA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797676102;
	bh=YsgJ0fQ19w9L5DK79C6JFkF5DWRDSHjr37dlST+x7Ng=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kynNh4kWSSXsgHR8izLeXm3yWoq2FAFY6rQ6ItDA2tEEOcHFG22FJvVcniNDcnL6p
	 x0Cdyl4EJFspgdy3l+Br/Og2Rk9rLeWZczESD3aAK+G5jrdVcAFx7yM8z+stlTmOQG
	 IBmEkc3sTNJCL6opJT3i1uU8ZStjcPc/pm3R8e1Uly8rOhC8BAHE7G3lOo90hN6EK9
	 PN1+w1g/UKkXhF8pWcV6xJvqpoXVROxg47UAJQcJtSpfh1acl7u7fxpZEpr/k2mgP1
	 LhQLwOah3aGR+Xxu8GpIBM54QWrMDZVrHAOGnWEfB2Ue6UnXLNarN/ZNWpYLB1b8hv
	 aMBelhUQdYpXQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B539140B21;
	Sat, 19 Dec 2026 10:28:21 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0CBBFE4E
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id F2F7E8207D
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id F_2orYR6m0Cc for <buildroot@buildroot.org>;
 Sat, 19 Dec 2026 10:28:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org DE414820D3
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.117
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.117;
 helo=smtpcmd03117.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=QLbJ/Q2Z
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
 by smtp1.osuosl.org (Postfix) with ESMTPS id DE414820D3
 for <buildroot@buildroot.org>; Sat, 19 Dec 2026 10:28:15 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id erffxsgFAW4WderfhxMscf; Sat, 19 Dec 2026 11:28:14 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797676094; bh=eN0vcKHmX65nv9y1rmUyG3CTTUuYW6+XSe+hGIYDxWQ=;
 h=From:To:Subject:Date:MIME-Version;
 b=QLbJ/Q2ZNzm8/xqb+t890j8ioWj0e1181RS40KJMLLyhPEvZJXjLBKfj1RfqmlY24
 UwRuM6/bnmPMvs3K4T1qx5s08GDlIimbvSVBcTgzlCfC877o90D5g5IKBnA5BDiZPW
 Uf8vH+j99GKeeaHvMfgsTS7d+nYIyEhIq9p1kg2KdYmoaMggebzBxhWhwQVmXpplmH
 b7QXe6CwaC1jKQLq81DYQd/jDVB+suX4Tsm84U9DeGoMAyhoNiAhTOuHTyLcCs0nY4
 o8tEKtCusyPmiJbVDKTubleU1M0ifS+V63PlBGh1iM23FN/PP2QWQ28sEQEe2PhNv/
 anuRysvZqQFdw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sat, 19 Dec 2026 11:27:55 +0100
Message-ID: <4042bbd7279237e0a16d1c58fa678bf7b19b7a92.1797676041.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <9ad454584a9dda96fdca5ed0c0417c3a0e93244c.1797676041.git.giulio.benetti@benettiengineering.com>
References: <9ad454584a9dda96fdca5ed0c0417c3a0e93244c.1797676041.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfAYucL2SaYstdso2NA0LhPcGG7GdZNmBblP1y+xGeKeaL0niWlElCBofWXtB+i+vnKkA5lTcNb9V6mZyZQLVLSuengEBfGpqqYe5q1t1M/iweW14Qe1i
 kudrBmW4GCp4dtteyTm3X6wWAAYdUkhVNMfjnORP0JEmGR8io7dkZPZJxZBDp6w3+23UTWFd1NNS+zahME1IIiKimrALFd3pLgOIY1blSLIBHmsbg/8Ely1e
 qbjZ66bVhjH/gZJVchfsyfbj69GCtT1OzJVy55yq4Gk=
Subject: [Buildroot] [PATCH 05/15] package/sane-backends: fix gphoto2 build
 with C23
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
X-Spam-Status: No, score=-22.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

If libgphoto2 has been built before sane-backends, its backend is built
too and fails with a C library that provides the const-preserving
strchr() of C23:

gphoto2.c:589:60: error: assignment of read-only location '*(const char *)strchr((const char *)*(folder_list + (sizetype)((long unsigned int)n * 8)), 32)'

Backport upstream patch to fix this.

Fixes:
https://autobuild.buildroot.org/results/448/448abaa1c12a6d68f3fe190ea87128ab64945b70/

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...ix-build-failure-with-GCC-16-and-C23.patch | 34 +++++++++++++++++++
 1 file changed, 34 insertions(+)
 create mode 100644 package/sane-backends/0002-gphoto2.c-Fix-build-failure-with-GCC-16-and-C23.patch

diff --git a/package/sane-backends/0002-gphoto2.c-Fix-build-failure-with-GCC-16-and-C23.patch b/package/sane-backends/0002-gphoto2.c-Fix-build-failure-with-GCC-16-and-C23.patch
new file mode 100644
index 0000000000..ea5bb42971
--- /dev/null
+++ b/package/sane-backends/0002-gphoto2.c-Fix-build-failure-with-GCC-16-and-C23.patch
@@ -0,0 +1,34 @@
+From d04d17b456d9847021b6df6eb08a3419a75172cf Mon Sep 17 00:00:00 2001
+From: Zdenek Dohnal <zdohnal@redhat.com>
+Date: Wed, 7 Jan 2026 17:11:27 +0100
+Subject: [PATCH] gphoto2.c: Fix build failure with GCC 16 and C23
+
+The function `strchr()` in the standard C23 now returns const pointer if
+const pointer is present as parameter and vice-versa, so if the returned
+string is about to be modified, non-const parameter has to be used.
+
+GCC 16 started to enforce this rule, which made sane-backends to fail
+during build when GCC 16 + C23 standard are used.
+
+Upstream: https://gitlab.com/sane-project/backends/-/commit/d04d17b456d9847021b6df6eb08a3419a75172cf
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ backend/gphoto2.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/backend/gphoto2.c b/backend/gphoto2.c
+index 758829aee..386cecb20 100644
+--- a/backend/gphoto2.c
++++ b/backend/gphoto2.c
+@@ -586,7 +586,7 @@ get_info (void)
+ 	  folder_list[n] = strdup (val);
+ 	  if (strchr ((const char *) folder_list[n], ' '))
+ 	    {
+-	      *strchr ((const char *) folder_list[n], ' ') = '\0';
++	      *strchr (folder_list[n], ' ') = '\0';
+ 	    }
+ 	}
+       if (n == 0)
+-- 
+GitLab
+
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
