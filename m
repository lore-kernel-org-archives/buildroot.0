Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C321C606A31D
	for <buildroot@archiver.kernel.org>; Sat, 12 Dec 2026 15:44:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=hQyQiE2M;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=gUoosHy8
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 90537404F5;
	Sat, 12 Dec 2026 15:44:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id x6vGHKsVDT59; Sat, 12 Dec 2026 15:44:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AC1E4405D2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797090282;
	b=q9z74hA0Mqt4hTcEPOHL8WvvqiB0KM9HUOJA5JuGmFEQ1aPbBCxxey+0U4wi6pcoFj0i
	 5oq+O1QBFGmV6g1Bj2zf2MRCEt4Ay3GBxuZkJvHDGR+nJRL09ricjQsfmVyvbmYA86MmV
	 Utgw3vQXrPOzOnvwbtfxe4YwgZvWQT5h2bctEK0cMBt1bA9ADTkxh+Yn7Fa+OxMBDjxF/
	 KzVma2vKztzILlayQoX0TFCXIYaWMerAmokNidkI4j/i2xY4vonyfdt33paLvPUlaxcPu
	 rL9UaO5Bm3VAgg6BDNSoUjJMCcvbyFQZ8yPWeqQ6vx3pV8c15u15F6c4imwKpHoUUzA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797090282;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Pk2UUieHFUT6Hg7oUKVCf3E0gQJUEnoNqJzbRM9D2pE=;
	b=Nx6dR4J9tWLs3RDgUHQ80apORViwb0UfSPmvvauNEjwP0pHp43aiBd9gVhod/vOVoIRk
	 MGKzc9nO9R9TpdgOe1/QYKcO41TkePM69GDumcd/9ViFzQqIqxN4fODcCsGBUzhx5eak0
	 zf00jcD+XsUJB7GVQnRZ7Cs51s+GnFu0AmWisPH4ACP3yTSS+KUQ5+Kr2JrExLiftu3hX
	 UKyrOwzzjjB5fSTIeTC8CgHUohH6vqv48OaDl+iFg/iM1js+J6OXaBPoSpDXxxkHdrM5e
	 Y+waXjwQ57u3qz7gCBVPkWZcSJSSMaLi73lqlwwTEMTAEScdbBNQENOZH5PONZtHUvw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797090282;
	bh=Pk2UUieHFUT6Hg7oUKVCf3E0gQJUEnoNqJzbRM9D2pE=;
	h=From:To:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=hQyQiE2M4qYGLks4luSb2X5U58qGBVt75C6azt2Nys6JtFTgpghjhf3FH0qTq3tdI
	 OYFBm6pHSI8LKee9ZA+nw7CXIlq/2AsDa9h9LUvOXHDrDnMzAHkb4PaZiqqTX9Ld75
	 6h7WXzPm3k39pMsjw1/aIByXQKVtbokAZBC/TiJZoZUGQdn+x60LvnD0URjBXahsBS
	 oOAie7Bfz2LU4O5nCJHAh6b55fQloBgLm7IasJQMSDCeW/Q5ewtWbMFDjf1KTaaTcR
	 qdP3jHSm9DzxvITAgr00EBuWPkkfJIWq+wao9lXN3PhxScShY/FwGPR1vMC10g/QoX
	 tK9mMhI9f5vEw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AC1E4405D2;
	Sat, 12 Dec 2026 15:44:42 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id EE6F2778
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:44:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id E0E28811EA
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:44:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YuEUib9vzGmu for <buildroot@buildroot.org>;
 Sat, 12 Dec 2026 15:44:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 552EB811DB
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.165
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.165;
 helo=smtpdh20-2.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=gUoosHy8
Received: from smtpdh20-2.aruba.it (smtpdh20-2.aruba.it [62.149.155.165])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 552EB811DB
 for <buildroot@buildroot.org>; Sat, 12 Dec 2026 15:44:37 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id cPH1xoWJ1PJBKcPH1xboxJ; Sat, 12 Dec 2026 16:44:35 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797090275; bh=57Hx8Es2lrIzKuYNuqzuvKHRBa4wxv1wXDOEYqhzWps=;
 h=From:To:Subject:Date:MIME-Version;
 b=gUoosHy8puU9BO7BldMQPCJEWEUScikPIu1l7JpPBFAZw9S9YgqMztLBk/AgaEUPA
 fA54yhAuI3+YHaD88jqZyB9tWLI+C9FhewF6ss5ET4mKMuuqDRVmqMTXv1TC8DxCWw
 CR6q1sgayKolbUU2p2zvpOky5LZZjGRbSPaNYKUm0ipvmp7Hy1mCVniRjBQIEapqvS
 XcthAHqOmG5924sllQIF6lbLnF59ahzhBB9mPRh1alQH6PuIwQ2Gi+m6nVC5aV9XlF
 eSbINtBs7lSjtXZgBfgqtpzCm+Lp/UkTEioYcf7l4H5hfWqZPZ/xDJGJVnqqr/jvl2
 8yms+qKHBrD4g==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: buildroot@buildroot.org
Date: Sat, 12 Dec 2026 16:44:33 +0100
Message-ID: <b83ee4bf7a20953160293f3ab864a36cd26a7bb3.1797090185.git.giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797090185.git.giulio.benetti@benettiengineering.com>
References: <cover.1797090185.git.giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFJrhDv3FqdUXRophCgSeaHyPW5g9fwHapr8I7ndkyEwsWJ5qsJcskGVrmQ3OhfYxKVwxqm2KPqimRCv1ZuRmEh+s/Hk7BuCmK2gCZ+Gf/g+KlrTNHtt
 j3aEvYM8SdHKANl59ROAqKqCuE3LmQHB+BhAhDwYf8EXbb6K4cbkO5K/9Xxn95MbV1X7TFTiikiQm4GeMWE7w6dKeNCiD51ro5CdAmhf4R//7RSpHNfVcEbp
Subject: [Buildroot] [PATCH 2/8] package/util-linux: drop wipefs from the
 basic set help text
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

Since commit ab4538c909 ("package/util-linux: Add option for enabling
wipefs") wipefs has its own option, BR2_PACKAGE_UTIL_LINUX_WIPEFS,
and util-linux is configured with --disable-wipefs when it is not
set, also when the basic set is selected. So drop wipefs from the
list of binaries of the basic set.

Assisted-by: Claude Fable 5.2
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
 package/util-linux/Config.in | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/package/util-linux/Config.in b/package/util-linux/Config.in
index 9e7d7b7bfd..99f677f9d2 100644
--- a/package/util-linux/Config.in
+++ b/package/util-linux/Config.in
@@ -62,7 +62,7 @@ config BR2_PACKAGE_UTIL_LINUX_BINARIES
 	  mkfs, mkswap, namei, prlimit, readprofile, renice, rev,
 	  rtcwake, script, scriptlive, scriptreplay, setarch, setsid,
 	  sfdisk, swaplabel, swapoff, swapon, uuidgen, uuidparse,
-	  whereis, wipefs
+	  whereis
 
 	  The setarch utility also installs architecture-specific
 	  symlinks like linux32, linux64, uname26, i386 and x86_64.
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
