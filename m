Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82EED606A31F
	for <buildroot@archiver.kernel.org>; Sun,  6 Dec 2026 17:10:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=BGiNxbXx;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=S/7tygT9
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 48FB480F26;
	Sun,  6 Dec 2026 17:10:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uD9ixQJuJYAr; Sun,  6 Dec 2026 17:10:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6236880F2C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796577018;
	b=DDvI/kUjuo/jmmFtHyK4yV/eEZMMGfM1/jU9cI0sU+XMyI1x469kJV4rX+9G0RzKoaiU
	 l60xM88NGjNSHv1jTBBCTVQd1WmPI+anapvOcM1ZDqh8OD/ekTsWZI8CbMKihu1CzmcQL
	 2VjJVBefoq9msTVFZ13x6/jdRiHdWw6dYvKHWrP0ULlqsQHfzlK7QosJl2XqusHBAvjGG
	 I4dqgpnWZSY0DRfuzIFh3xmigxKgSxZAZmLG+JVcZlRqcn5S/+lzwok8//2+Fd3kKRu5v
	 XzHMls/Sr50qGSeIsQSFPXZIqlNiaplT7WiKO3uEolkfMvuJ8rtRF3VIMHvHgWXUb1Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796577018;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Vlr42DGQ+IH0a5ggZsQH3NRLlyA8F8Q1Ns2A5wW55sw=;
	b=cl5ELfbGsn+N2055TgjrMh1uQxckk0kQSV0smX5CpNg7fJ/J6jqjJj6NOMPzq/YdoQMj
	 Vf0YFlXo7/itU6RHPZiGGQQEEbxhZ/p1weBvR1QA7HBZTC+A8hkGvnsTUT22J39E/+B6L
	 lApmH8g+1RnHNDwFBF3Ga//CgTpvgVejlzgNC/vKVmSZkYe2PCm/s+NmkajnYfJLIVMkU
	 s3ImkKDkSF+GJxNE9+HvnELE/ufNtusS2ObnQpODm4WVtM1SMm4kqNStF/RU8u1Bz+ijl
	 eZC5NAS906I8cbDkFxupf/B34YPNqml8v3U7+P3lGoiya1e19Sg3y1C3FULo9kvNoaw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796577018;
	bh=Vlr42DGQ+IH0a5ggZsQH3NRLlyA8F8Q1Ns2A5wW55sw=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=BGiNxbXxBUpBxQ9efw6pRgghm58HsoyYiP0PdmwdQ2xcoCYjgZz+w15Bem9U9VCXS
	 uOm2qZRcCyTJ6hsbUgMJFjH1YHI8oAlm5QMbs+fS7Um6jg/rxFCxpz8oUxnfS3KOA1
	 StCr49TpdSg25EzOWkxNQxexOrroMdhWu8gfbAyQSsPbmsMjPs7qNY7CrDPCNpeOJJ
	 MjJytJ2/6ciKhYh/92nKmH/5os03Sk4K4aEbkdM9ud53zFktXzcQVVe49b9ugBnA9M
	 +zz568HDx7lVpMUkfFlnC+pW4pZ5aJlK1e6e8h+npes0xWMq7Xy4UaPdXBbw/ffB21
	 NxiukgxN5jgcQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6236880F2C;
	Sun,  6 Dec 2026 17:10:18 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id D3B6C2FF
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 17:10:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C5D0340079
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 17:10:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id gncZg9CbP3dM for <buildroot@buildroot.org>;
 Sun,  6 Dec 2026 17:10:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5E05E4005F
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.146
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.146;
 helo=smtpcmd13146.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=S/7tygT9
Received: from smtpcmd13146.aruba.it (smtpcmd13146.aruba.it [62.149.156.146])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5E05E4005F
 for <buildroot@buildroot.org>; Sun,  6 Dec 2026 17:10:14 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id aFkYxvOinmE5TaFkZxhL9u; Sun, 06 Dec 2026 18:10:12 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796577012; bh=ftov7mHrZd3FjQnhKhdvzaYph62tK7J8UVd7CZm8kaI=;
 h=From:To:Subject:Date:MIME-Version;
 b=S/7tygT9xw0dr5Vg3ltLMjPYSVUkbtLAtQ3l+1TWlQ9DCit6bI1rzplorXH9SWXME
 PAtMyGfDx2nVq99d6dwApVBEACQi6ExEHMmq7Aat2zMfnEQETz5Ilvtn3q7iCIFF6t
 96fnld6ygGt3O+I7CQeiPreCea1wmUT1DH3mX9BNwWfBSrdbMnWz0xGAHZKBl+DksE
 HH1rVrmUm6fW4L9qDvm2RFW0EVd+wWovhN87GXOLsuL4kWzYhLvgNmc6wU70d12C4K
 qdhc3t/wzNeG54ihH28F5nbNkML00J/QDY8u93dmCqV/1NoG1Gnu0+4tv5eqeL9fUL
 efE8FfywRrWaA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Giulio Benetti <giulio.benetti+tekvox@benettiengineering.com>
Date: Sun,  6 Dec 2026 18:10:10 +0100
Message-ID: <20261206171010.2025053-5-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206171010.2025053-1-giulio.benetti@benettiengineering.com>
References: <20261206171010.2025053-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfB4m3IolL4pYJ9WeKIOtkIgPwYoLh/yaWdtwyE5aYk2Bnn58phxvDxnkSNiWXnrTcmH74BpeIx8VZsKL9+up0U4ELECOqV3nDeRx7Drkn/liXPZ1uv+y
 MlnDwrj22Z/wP3tuwDMP74ifFbJwFYGibKwN+yb4Ap3K+NMWYSUQ622ILryRkoR3ztOm90BC60mNH6K5CVcPqNxKTOffGXQtvLta5mJlebWIStKN+VQS9Ki5
 2sz3mAkBTVfQ6cDkjRBX7bOCBloxGzRjEIObKaLtZ6QZyvil6FyudY1i/VHmwXzxAdwkDK1F4qolgLuNXbKjN70Y+NBu+AzR3xV5swAjGa48tm8V8MganDPd
 BLaheneiOnIciTogCqOcrsaPolJjosNNQWmpkcIUI2lq8XIOhag=
Subject: [Buildroot] [PATCH v6 04/11] package/liburcu: enable on loongarch64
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

liburcu supports LoongArch since version 0.14.0 (include/urcu/arch/
loongarch.h and include/urcu/uatomic/loongarch.h), so it can be enabled
on loongarch64, and lttng-libust with it.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti+tekvox@benettiengineering.com>
---
 package/liburcu/Config.in | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/liburcu/Config.in b/package/liburcu/Config.in
index d30abc526d..83ae83e7fb 100644
--- a/package/liburcu/Config.in
+++ b/package/liburcu/Config.in
@@ -2,8 +2,8 @@ config BR2_PACKAGE_LIBURCU_ARCH_SUPPORTS
 	bool
 	default y
 	depends on BR2_arm || BR2_armeb || BR2_aarch64 || BR2_aarch64_be || \
-		BR2_i386 || BR2_mips || BR2_mips64 || BR2_mipsel || \
-		BR2_mips64el || BR2_powerpc || BR2_powerpc64 || \
+		BR2_i386 || BR2_loongarch64 || BR2_mips || BR2_mips64 || \
+		BR2_mipsel || BR2_mips64el || BR2_powerpc || BR2_powerpc64 || \
 		BR2_powerpc64le || BR2_riscv || BR2_sparc64 || BR2_s390x || BR2_x86_64
 	depends on BR2_USE_MMU # fork() in test
 
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
