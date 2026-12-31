Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E107606A31F
	for <buildroot@archiver.kernel.org>; Thu, 31 Dec 2026 13:10:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=dHpDhf+t
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 5C0C76076B;
	Thu, 31 Dec 2026 13:10:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id SiV6WDxICOek; Thu, 31 Dec 2026 13:10:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8D5D06078F
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798722629;
	b=kANbYcqFlxFgmo683qsoDZpapTKeyCZio9p5tMxEZU3UY+SbMnQNaNTpie6ER/lTIhzd
	 uuTink1Pl0utuJyzRm4EUHLDkrbxRTTo7BN88ukBwjM81cv9SkbKLAglw/9ZkAyHMyvoJ
	 e+JbcFyWWmM2mA7JwFxruCIgSeKbPBQceTfEa6KJeXVD5Lpnv98Uh0/UhcDR3lkN7oNYA
	 IgfcLby3wXP5P8yMudJKbNJrySoRT6nmz7Jrq4Trdzsjo5csfwKwp7JmhXuA+hEESotCO
	 VZYHoVlzyZq1ro3Z8mPJ+DKXQwCKzh6iseQ5Xxi1Loh/hMxSXv96kitWU14ql46OqYg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798722629;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:To:Date:Message-ID:X-Mailer:MIME-Version:
	 X-Last-TLS-Session-Version:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=kA7FgN2x3z4kj9vyl0sVhGvOapKZyW+8LGHYBgc1VP8=;
	b=KLKg3fykWsZib3Osed0hFqqHB1po/sOxumAyfTIujW1IDogoJ0hsIEnIV/2uq+/Hlfx+
	 tvWpT+OwHP8iKrX6g/uywxD1y+Av4Gpo1dASHe2Cq+1knu2M53zJZYDkLh+7I8UgeYxPU
	 akIr0YlnCmFNDm83TXxuC5ceJavR3qGAmG2uj1O/iPQ2oJYyUAy6QUdnV17BY2ePwieuD
	 h3LxIuihtdidwLwbiQmCsjqhqz/4RGEDbhI3KthqMxV7rgcDIAVaoTfA8rxsz/UIE0Hg3
	 ODv6xqOlIF1QZgNNprFnygV+m5ESqVHkPH72TyKPhKSmZEdiusoeh3krWwkVTSRkVtw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798722629;
	bh=kA7FgN2x3z4kj9vyl0sVhGvOapKZyW+8LGHYBgc1VP8=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=dHpDhf+tRUlCY0Pi4YPqvcrZFvr4gbq93LZ/ur2CFB2YNNPGT0Kdkzbf2LuyJIPEH
	 GsRMYjsdiQLqzZnHC/fUFc/gWwbQnJrrzfWe/ACgQ46437FHNm1zJXQx+Il+eEoEKi
	 4X94qo0bdwtYd0aP4T5fkQXsUm+zyjrlnX6buPxhp8vdjQsl/4y1+YEw7T5rr8HoBC
	 6sll3O9OHhWVDRBtDlUK+3p2rNnb7BVcxVR9RD81yNu418UZoSJCcDQFPmbipXnthZ
	 z/IN1mjhZ4LxJB5Qtu0PV/vUhs8cpk891oyHC/MuE+Kzy1plpzLqzeVHxRShXgZZwD
	 jlmMPzqd5xqcg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8D5D06078F;
	Thu, 31 Dec 2026 13:10:29 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 2DD94106
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:10:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 165BA40074
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:10:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id v0cdT2WngjJL for <buildroot@buildroot.org>;
 Thu, 31 Dec 2026 13:10:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 1A8884005E
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 1A8884005E
 for <buildroot@buildroot.org>; Thu, 31 Dec 2026 13:10:25 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 3D3F51A0206;
 Thu, 31 Dec 2026 13:10:24 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 113DC60343;
 Thu, 31 Dec 2026 13:10:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id B74FE11550051; Thu, 31 Dec 2026 14:10:22 +0100 (CET)
To: buildroot@buildroot.org
Date: Thu, 31 Dec 2026 14:10:17 +0100
Message-ID: <20261231131018.53655-1-thomas.petazzoni@bootlin.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Subject: [Buildroot] [PATCH] package/boost: properly propagate openmpi
 dependencies
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Thomas Petazzoni via buildroot <buildroot@buildroot.org>
Reply-To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In commit dd93329d1d9b906185f1e00c15e22c18cda66e6e ("package/openmpi:
only enable on 64-bit architectures"), the openmpi dependencies were
changed, propagated to BR2_PACKAGE_BOOST_MPI, but those were in turn
not propagated to BR2_PACKAGE_BOOST_GRAPH_PARALLEL, which selects
BR2_PACKAGE_BOOST_MPI. This causes this kind of build failure:

Makefile:588: *** openmpi is in the dependency chain of boost that has added it to its _DEPENDENCIES variable without selecting it or depending on it from Config.in.  Stop.

Fixes: dd93329d1d9b906185f1e00c15e22c18cda66e6e ("package/openmpi: only enable on 64-bit architectures")
Fixes: https://autobuild.buildroot.org/results/bdd27c7b40e92f7875ed579286d3e305c8323f20/
Cc: Yegor Yefremov <yegorslists@googlemail.com>
Signed-off-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
---
 package/boost/Config.in | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/package/boost/Config.in b/package/boost/Config.in
index 9d0e13abe6..ad650cb92c 100644
--- a/package/boost/Config.in
+++ b/package/boost/Config.in
@@ -157,20 +157,16 @@ config BR2_PACKAGE_BOOST_GRAPH
 
 config BR2_PACKAGE_BOOST_GRAPH_PARALLEL
 	bool "boost-graph_parallel"
-	depends on BR2_USE_MMU # boost-mpi -> openmpi
-	depends on BR2_TOOLCHAIN_HAS_ATOMIC # boost-mpi -> openmpi
+	depends on BR2_PACKAGE_OPENMPI_ARCH_SUPPORTS # boost-mpi -> openmpi
 	depends on BR2_TOOLCHAIN_HAS_THREADS_NPTL # boost-mpi -> openmpi
 	depends on !BR2_STATIC_LIBS # boost-mpi -> openmpi
-	depends on !BR2_sparc # boost-mpi -> openmpi
 	select BR2_PACKAGE_BOOST_MPI
 	help
 	  The PBGL graph interface and graph components are generic, in
 	  the same sense as the the Standard Template Library (STL).
 
 comment "boost-graph_parallel needs a toolchain w/ dynamic library, NPTL"
-	depends on BR2_USE_MMU
-	depends on BR2_TOOLCHAIN_HAS_ATOMIC
-	depends on !BR2_sparc
+	depends on BR2_PACKAGE_OPENMPI_ARCH_SUPPORTS
 	depends on BR2_STATIC_LIBS || !BR2_TOOLCHAIN_HAS_THREADS_NPTL
 
 config BR2_PACKAGE_BOOST_IOSTREAMS
-- 
2.98.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
