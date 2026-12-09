Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73358606A31A
	for <buildroot@archiver.kernel.org>; Wed,  9 Dec 2026 21:43:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DK/TKcP8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=DYt7vJGC
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4E89B81F9B;
	Wed,  9 Dec 2026 21:43:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 24u8iDQ185DF; Wed,  9 Dec 2026 21:43:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7C94581F38
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796852589;
	b=EUGsFSNnmJwdfSpmb+CqlriTKO+0R7YTquJeniWU7pI9PUhqU6gwWgaGhSohPF+YX8Qn
	 C9LV4lvK1zjzGZu7t4dbK9F6Ohx+GFDjNIIfd6ea1GpZuXvPUrnE9bxYX27KkkDQj4Hbl
	 Xk11eD8BCq+iENmgEoea60mvvQCbm4SjN8W1YCXmB38f1/6juPsfXEq9CP4faYFOaQf74
	 sejVbHFLHHwCNnVNr5owIyoomiUnunnVUlMW/QjjBanP7zhuFvlkB/tUoTEPJDKaBvJrJ
	 Qz2wYVzwmXIr0MqvoZNEd4xnnbxN8J5TrJzwt5bnyKGi+nj06X/39ZDDFNAnjk2Hq8g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796852589;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:MIME-Version:
	 X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=2ObJB6bEP4XFrx/N74glHss7qJjq+lSwETXSSPQLg2w=;
	b=GxAWuAM/X/UXzB8lrSZvJ1ho4mwu+gOiVxwwKF6eYb4uBF5Ad+L8V2M2lGBemT5LWxr/
	 V0pCN/us81a/TUpPSeRqD2AE14etBPs0c5NpFrNFeMTb08Zrz5GhF/tUOqt6AuYNs/NZm
	 xAPV72m+nqz5WJ7DOvTCFcbfGPKskV8XwjFCQO4Zfh/6RKxITE6vBUYITSQPNKEpt7oXu
	 LlcrCFOJB56lICKlDxU6Te2sjrWxigSRJJ1VycGDii97JwE8l2rk+U53wCduOfAWDwtBp
	 gflw+pi9lQ6bD/iotuZ6t9LUMb/81Aj1yuZa6XnKDJiaBpwct8We0qCwg1zYH1HcUkA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=DYt7vJGC;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796852589;
	bh=2ObJB6bEP4XFrx/N74glHss7qJjq+lSwETXSSPQLg2w=;
	h=From:To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=DK/TKcP8kvkNaIFf394I2Ob27UWznkVt8zClqkdnMoZN95ygUzu5peS52V5TWaJ7C
	 uImKRJ1RiDDNNWfkk4MoBYfn1K5UnrNv8MzG4XRBXrOnFt9OgoZoMPGY8jkFc6az45
	 9Z0UlfRlpR58QLbWke+Kh5jvPBunCF2PqXowz4nSQaRAnflXU19JEwjxM4+A/8tmHB
	 TPn7PK5j45if0WPmNhQzdxeOOOEN9j2VqBPgzEouaiVeFXNC7lM/N+MT0wYV5Xv5Md
	 Uxnv1l9KcD2hDx+17btlYMamIYVt4rV/BhBe+NPRUAe4pX3fVzyG/zQeBcKDv8sHtR
	 E1FIuRS+WVSQA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7C94581F38;
	Wed,  9 Dec 2026 21:43:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 0CA2B372
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:43:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E5F2181F38
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:43:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L6tuJmamuLlY for <buildroot@buildroot.org>;
 Wed,  9 Dec 2026 21:43:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D653581E85
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.132
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.132;
 helo=smtpcmd04132.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=DYt7vJGC
Received: from smtpcmd04132.aruba.it (smtpcmd04132.aruba.it [62.149.158.132])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D653581E85
 for <buildroot@buildroot.org>; Wed,  9 Dec 2026 21:43:06 +0000 (UTC)
Received: from localhost.localdomain ([80.183.149.96])
 by Aruba SMTP with ESMTPSA
 id bPRKxLhHQtleFbPRKx17VG; Wed, 09 Dec 2026 22:43:06 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796852586; bh=dwi5yLSooSht1aHdoM3DVvoNEUGlzad6FXm6+Gps71Y=;
 h=From:To:Subject:Date:MIME-Version;
 b=DYt7vJGChxd+VsbiUi5ch6twap8SmX52w/XF4F+Eb6t4O78VMYWD2NV5OeSoRi+RQ
 Yg42aSYymfdWvf0UuCK1w3rJP8PXUbx1k/ynbC2icec2i+AW5hSYDarqB9Y7jtlxzP
 qdDT8zy3dOAY+NV9d8ThK2AkSTV28Z/mD8/i7/GGG+X3wdAzxAtzoa/a9Scp4lFLUg
 LHvVv4lFdm/M1kvT/WH917ACm4Zv29E7/Mm7xwhHNnVkMqNn9TlQAQrFNmUl5RPaI1
 q6ddLKl4eu8K7UDHTDtxKBnnSDCKKxnK8n9RSiS2/FjsvPFsT+rTINmi7JoSq5HyXH
 7ZWYV9L1fggRg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Petr Vorel <petr.vorel@gmail.com>
Date: Wed,  9 Dec 2026 22:43:05 +0100
Message-ID: <20261209214306.3307011-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfAF4um4bY/vr7LPaeIL5WPZT7SEkxFc7k/ksov/vKOYreVszt1mrG1Q8QbinBSEtkvd2F52zwANTZhvvx+2fUci+7WQTyJsHL/FWSKd0hwQDj4P29EXp
 z9uv+KBjOLQ1WBteOuAqe2tcIJS3vbQHKGjhO/z0ukJcwjko6LSPmze/we2xq+WOXecv8Ed9kYx29lrKoDKVUTyatnGHLjEX0mDERyFl6eX9QvhABFwomBLm
 SegaFM0sRcglNnPJceX8buWDfCbRFNMvq5sZV+eKqhwV+HKkICCZCKDrhAJzcD0QQGkK/qWzK2HRA4j8FhuMEQ==
Subject: [Buildroot] [PATCH] package/ltp-testsuite: use the target assembler
 and linker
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The KVM tests payloads are built with $(AS) and $(LD), which the
configure script does not set, so they default to the host as and ld.
This only works when the host is an x86 machine. On other hosts, the
build fails when targeting x86:

as: unrecognized option '--32'
make[4]: *** [../../../include/mk/rules.mk:10: bootstrap_x86.o] Error 1

Pass the target AS and LD in the make environment.

ltp 20260930 has the same issue.

Fixes:
https://autobuild.buildroot.org/results/641/6413667cd97ad191741beb24db15e00bdaa2d1bb
https://autobuild.buildroot.org/results/919/919a02e234304a226ae1d1d030c015daed4cc8bc
https://autobuild.buildroot.org/results/be1/be1e80f1fe6e35e9c6e2d8541914dd4714856c80

Assisted-By: Claude Opus 5.5
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/ltp-testsuite/ltp-testsuite.mk | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/package/ltp-testsuite/ltp-testsuite.mk b/package/ltp-testsuite/ltp-testsuite.mk
index d1fb40ed55..275d96edfe 100644
--- a/package/ltp-testsuite/ltp-testsuite.mk
+++ b/package/ltp-testsuite/ltp-testsuite.mk
@@ -68,7 +68,11 @@ LTP_TESTSUITE_CONF_ENV += \
 	LIBS="$(LTP_TESTSUITE_LIBS)" \
 	SYSROOT="$(STAGING_DIR)"
 
+# The configure script does not set AS and LD, which are used to build
+# the KVM tests payloads, so they would default to the host tools.
 LTP_TESTSUITE_MAKE_ENV += \
+	AS="$(TARGET_AS)" \
+	LD="$(TARGET_LD)" \
 	HOST_CFLAGS="$(HOST_CFLAGS)" \
 	HOST_LDFLAGS="$(HOST_LDFLAGS)"
 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
