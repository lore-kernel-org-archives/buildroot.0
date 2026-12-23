Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BF89606A334
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 20:35:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=cUKWaK2k;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=MKd+Cxm1
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7AB9440B91;
	Wed, 23 Dec 2026 20:35:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9ZWe-j3T5t0n; Wed, 23 Dec 2026 20:34:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 85F2840BAA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798058099;
	b=AYcdMk2UCyGU78KxT68kYTPXiD8wSujAralweZ4zxev8t27bs+5yqvOSfyr617xbsr3D
	 j1kd180SUl+m60KxKzupfl4tUX2nSdFhMNa4RvNwJdHeK2oSckfqvqAJR2DN9RL1e28GD
	 7GiQIFu0rwxXdKXx1c4lMn7q6Mz9lD1XBPoHPcH7V0zTfQXk9kG/aE0eIiqtMFSPamFqZ
	 XzTArfJFld8AzIrDkavVGr62yGg+RWSKD2iaKRJHSa740f82u6kP/aS/by8dmaUeaJZZC
	 6h8GWJ2zArlJCyI+flzAYFb7kwgl6udD1jsd6QKWLlhzNHQp9ZQpJFOSrjCW2+Dh7MA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798058099;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=5yRmn10QzJ6adLq2WFdrfmoQ/M9ub8wmEPr06uDy9hY=;
	b=pF/vCVd0LtX/zKPzD6LTH3MHJ8ii0A428shTYA/H2cPmbwmguC4VutQoQoaCtJV+dvlH
	 H5rD482FStR7fVgwox2LJwTpfV6t3xJqaVAhNyLdWjqgd+Ue9RY8ziyYZM50lw5Sm9IOv
	 n2PV0F2YOpKNz2WoRdRerYBX42IXt91p7SvW5c3aKsaRJgpFe6KTcy1vfkmOFL2dV/xga
	 DDV3eWNzWEy5y/+epE+MboR/Xeoyxpzj8lTrYZPkqOJEeZjCOolO5nIzbSetrLNh93CH1
	 +a5Crn2Ayf2WDQOIE4AR0E01vX7xq5ABvbJ+8qwvUFJhA6Q4CgXO7kxTP/Rp7/4i63A==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798058099;
	bh=5yRmn10QzJ6adLq2WFdrfmoQ/M9ub8wmEPr06uDy9hY=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cUKWaK2kE1ZvdfH3L074m5ZkMqrIepznyv00dXVWLnCkuhaV7xONsp8i7wKZcoGRA
	 mvWcA9PE2soCqRaS8zcoJIoNPdC6bQ6VEjYtZBjfLoJyWBkLGG16fPdq1uBRokIW5x
	 E2K8n4P+y7WGNqXyza5LUjQ/+MQNAlsLpRzUMVhrEl+/a7IEDilTyBKrXeKzxNC0FB
	 6+RtCFwuooHrRFpY4Dq3Tptq671cv/IjrYV9aUKIH6cAqMSAJU3Kb8OpE5JRQ1jjtq
	 /uoUp0qAEHrN7idS7awwaE8HkcSZP4fbSPgozNQ/zWWpFzbUOH0lRdY9sPBTVkSGUO
	 sXlQgHTqWD3Vg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 85F2840BAA;
	Wed, 23 Dec 2026 20:34:59 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 040C0345
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:34:58 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 010E06073D
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:34:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id k1o711iBzjEJ for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 20:34:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org CB4F460AB0
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.101
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.101;
 helo=smtpcmd02101.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=MKd+Cxm1
Received: from smtpcmd02101.aruba.it (smtpcmd02101.aruba.it [62.149.158.101])
 by smtp3.osuosl.org (Postfix) with ESMTPS id CB4F460AB0
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 20:34:56 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gT32xpLe6kTaPgT32xQe4u; Wed, 23 Dec 2026 21:34:56 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798058096; bh=gADmr0Wh+VHyFhleeW8kpDA/xn5rTn2UU0jq66JYn8Y=;
 h=From:To:Subject:Date:MIME-Version;
 b=MKd+Cxm1Gl3zhD0jhSbKPWlDFhZZuBuJzp/ip5Xlrei1qoFGWm7l3hcw1f97/Q566
 sEF08zQ9oDQBv/67pVOWlVbdNHOhXHW4wk15nsuU5Ya1MGqalDaq91wo7VL9NhlcWF
 jUwnLO2uRaVhrjOkZ/tg9UCrVeBWLxK4iq5qWTS5tkVCPkkLFjzX1UauW0QhlyV8bm
 yY0UscrMYbRUvtWVr038Vero5h+bKklW8FpQYkPyaLnemgJdm/T8crljvz8Itdi9Iy
 A07OI/1E3HJcFEppiFDnNIePemU/Xyen0dfFzPFtvjNMSJYbocKZSU1OthpuMU7beO
 rhV/3iAGJ9Wyw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Laurent Vivier <laurent@vivier.eu>
Date: Wed, 23 Dec 2026 21:34:50 +0100
Message-ID: <7579810b2897c145f4e39c2160d12a48b8bb36ba.1798058051.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <b1b07d25df0bbd4c0ad6d46f9f162bbf20d4d350.1798058051.git.giulio.benetti@benettiengineering.com>
References: <b1b07d25df0bbd4c0ad6d46f9f162bbf20d4d350.1798058051.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHL8OxnZ3f1SWbCx7M99LkKwX8Vkb66gsixAASrraCknlclXJFVLLSo5M1LRPG2EjA/10MLEcV4TfXzyC/3HGKN5fn8l4cvgdeRI3XTfzrXw92um06Fa
 7k18M/+9LTMB0t8+GmCLf0znJd9KetFG6emYV1GVvk4UX8N/wHS55W22Q+eBXoaiOsSm9XN++Ql9wL5tleSlvcyuT2nednMURdNefG0WhLkBo3p8oa4TX4vB
 5OlEcBRDxeWBfLNRZVQvNQ==
Subject: [Buildroot] [PATCH 06/10] package/petitboot: fix build with musl
 and GCC 14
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

GCC 14 treats implicit function declarations as errors. On musl,
basename() is declared in libgen.h. Backport the upstream fix to
include it in the GRUB parser and the ncurses plugin UI.

Fixes:
https://autobuild.buildroot.org/results/8b171881665a786260c3860f18a717e9fc4b92a4

Fixes: 5eb0203cb05c ("package/gcc: add version 14.x")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 ...Include-libgen.h-when-using-basename.patch | 45 +++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 package/petitboot/0003-Include-libgen.h-when-using-basename.patch

diff --git a/package/petitboot/0003-Include-libgen.h-when-using-basename.patch b/package/petitboot/0003-Include-libgen.h-when-using-basename.patch
new file mode 100644
index 0000000000..360e20d307
--- /dev/null
+++ b/package/petitboot/0003-Include-libgen.h-when-using-basename.patch
@@ -0,0 +1,45 @@
+From a316646197feecc3bca0c2280bdf78f92da78dc6 Mon Sep 17 00:00:00 2001
+From: Achill Gilgenast <achill@achill.org>
+Date: Wed, 1 Oct 2025 10:16:19 +0200
+Subject: [PATCH] Include <libgen.h> when using basename()
+
+basename() is part of libgen.h in POSIX, so import it before using.
+
+This fixes the build on musl libc with gcc 15+.
+
+Signed-off-by: Achill Gilgenast <achill@achill.org>
+Upstream: https://github.com/open-power/petitboot/commit/a316646197feecc3bca0c2280bdf78f92da78dc6
+Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
+---
+ discover/grub2/blscfg.c | 3 ++-
+ ui/ncurses/nc-plugin.c  | 1 +
+ 2 files changed, 3 insertions(+), 1 deletion(-)
+
+diff --git a/discover/grub2/blscfg.c b/discover/grub2/blscfg.c
+index 94aca00b..3b4d95b5 100644
+--- a/discover/grub2/blscfg.c
++++ b/discover/grub2/blscfg.c
+@@ -3,9 +3,10 @@
+ 
+ #include <assert.h>
+ #include <ctype.h>
++#include <dirent.h>
++#include <libgen.h>
+ #include <stdlib.h>
+ #include <string.h>
+-#include <dirent.h>
+ 
+ #include <log/log.h>
+ #include <file/file.h>
+diff --git a/ui/ncurses/nc-plugin.c b/ui/ncurses/nc-plugin.c
+index f897cc8e..1152bf3c 100644
+--- a/ui/ncurses/nc-plugin.c
++++ b/ui/ncurses/nc-plugin.c
+@@ -20,6 +20,7 @@
+ #endif
+ 
+ #include <errno.h>
++#include <libgen.h>
+ #include <stdlib.h>
+ #include <string.h>
+ 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
