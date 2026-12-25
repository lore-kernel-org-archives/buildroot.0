Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED1C7606A31A
	for <buildroot@archiver.kernel.org>; Fri, 25 Dec 2026 14:13:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=B5jlbGos;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=j4FfPHio
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3548C80E3F;
	Fri, 25 Dec 2026 14:13:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 45QSKlNq-dGD; Fri, 25 Dec 2026 14:13:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 3F2D980DE1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798207999;
	b=Sz3fMKLEAaQ54sdzDu5tmENW0dbHPMNwDmsFO8A2mjdVHuxUeklQZBzr4JGogHjWqqzl
	 7iOTuh3ccUnnpIfMC++ZrrHC6ESqps7LIq1+gobjJoLHQuavVPSMjysmggo2mm9rKzTQx
	 ISjXUzjSVEsm5XFrPLmIJgBBL+N2/yKohxqfzXqp58WVfehk98K2Ljm9Ls4VIYazHPXQt
	 +BsE9449vYQ7KdJk+7Qw/G1js817UssWHdsPxYlCBMoHJw+0LNnaF5NAd/qf5B0uwyMkR
	 YAMJHpLKx0U3y2+lrLga/HVeem4gbLhNN6jnKgYcZqGrrF0u3HBdCXrbUbxYzXCxpSA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798207999;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:In-Reply-To:References:From:Date:To:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=ZZSqZ37nvXcevLB14EX8M65gsKd4eWSpRqU0s4C7kzY=;
	b=KSelASiGnQ23AUWGrkWk59Z1pcgnuVOlwxKgsiA1JtfSZ671UtMFPEceJ5I0w/NInHxY
	 s1LvM/W/KQNkgYUy18mxrM8VWPAzDEeOz2rCrFFZGr/6BDtskSbAOfscVB6duuwSFTwNO
	 RmCH3OCPOihsk4DIzayFFL5ZGNIBvYKTXtaA0zW2lCMoeIVF8I6E5qKU/KachZp6KUJOf
	 8ChaFeWOSMYTLBHt0huAVRNR4Fw7GJUEMcTdOchZmP5A/lg8ShEkPX44+kKkwTMa+oORU
	 QbY9BSZGx1At7hKEc7PSzMhDklkFiabd+mS+KuHTdChV13VO+WgI8GFPxsBK3oJoqbw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798207999;
	bh=ZZSqZ37nvXcevLB14EX8M65gsKd4eWSpRqU0s4C7kzY=;
	h=In-Reply-To:References:From:Date:To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=B5jlbGosgFszsZ6CcY6frhWvE6793CjQ+/P1Rf4na5Q1SElWPWAqpfgePvt6FvlJX
	 m6NtQkZtSCAOEByqAVsI58TZc/ZSJXgiy+RJUkxIUYE6iUwNR9CL1ntPn6fv/+D8/q
	 2izhMtmrvtuVGexF7aWEK5FKcpGsMPj5QXE6h989I4KIFFbJOWsiKvsEqjuKjXHPXT
	 xiDpXHSqEDolV36lvtn8tZ/+cME/q/ne+ALnfRRd7eCsRQJsDZoYblLEnpzp+SG4WQ
	 uWKy7r0Say9aSDXuJ6GdYZMHOiFldt56jyBHWF3eE/TVmO/Pn6uZw+igZqYOrKgcUg
	 eUmG9mVoIv3qQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3F2D980DE1;
	Fri, 25 Dec 2026 14:13:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id C90A56C
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:13:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id B9F1D60649
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:13:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id L-KYz3x1E2N3 for <buildroot@buildroot.org>;
 Fri, 25 Dec 2026 14:13:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org AAD476064A
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.146
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.146;
 helo=smtpcmd13146.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=j4FfPHio
Received: from smtpcmd13146.aruba.it (smtpcmd13146.aruba.it [62.149.156.146])
 by smtp3.osuosl.org (Postfix) with ESMTPS id AAD476064A
 for <buildroot@buildroot.org>; Fri, 25 Dec 2026 14:13:14 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id h62hxxdSUct6mh62ixFMgo; Fri, 25 Dec 2026 15:13:12 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798207992; bh=71+VdL7MHlD4KL/v6iJE/dFN495kS50ZZo8ljeTzHWc=;
 h=From:Date:Subject:To:MIME-Version:Content-Type;
 b=j4FfPHioUFOJ4A1ZtwCICh2isnJHQyJBHZj1N1KyAhvnw5PxjbMqqsaJP+5HfIOz1
 9+pqPZit4/eNDwlw/09bR+w192DFhzIcHH6iuOG+s5Sbg3oWDVHJIq9+Vhn+olLcn7
 Hv93S1o26keW4PTTqIfKeRoF+s+yAJieL1tBkui/ujgW6qG1NHCmYgxNOsxVFVqpPD
 jHyyelRmYYmfmdhHtp9gGiy3giN+WMKHdHxvRxvDUQbrout2d7FdTlqlYcmnbCvVFi
 5qRVVo3qhrRayl5zcHsk20Tib+PWXtp60TmdB3yQAGtAZeLPIDNpE/fgAeImTrYQcg
 Wf4jbx2heHCmg==
Message-ID: <33be9c4adcaebdecdb0fef3113f0a1a40a573108.1798207954.git.giulio.benetti@benettiengineering.com>
In-Reply-To: <5ad95a75ead3b2637aeaf4241bf4a42bb9a2864c.1798207954.git.giulio.benetti@benettiengineering.com>
References: <5ad95a75ead3b2637aeaf4241bf4a42bb9a2864c.1798207954.git.giulio.benetti@benettiengineering.com>
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Fri, 25 Dec 2026 15:13:02 +0100
To: buildroot@buildroot.org
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIm4UINKXUSyoFwtOJARljnDUHmtYDBHriRxGX8JX4YizepazMeEr6o3e89UvquGo5j5sYuXZ6pWOqGe7g5V4W1KHIN2pZRUBydCano2VY+kKQyv0F/c
 XT9wpyNd5clBfgejln4XVRVkA1xpTWXQert2n95WOw5xwm40F8/MGjDAKwmbiNq/Vb/m12zKODv4eawKVF3R63NdmPbldWpTib13rUWOTUU3LEvlgW0UBHms
 LP6DAhhlwS5CFm8LzsWVOQ==
Subject: [Buildroot] [PATCH 3/3] package/Makefile.in: let msgfmt find ITS
 rules with per-package directories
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

udisks fails to build with BR2_PER_PACKAGE_DIRECTORIES=y:

msgfmt: cannot locate ITS rules for org.freedesktop.UDisks2.policy.in

polkit installs the rules in $(HOST_DIR)/share/gettext/its, but msgfmt
looks for them in the HOST_DIR it was configured with. With per-package
directories, that is the one of host-gettext-gnu, where polkit.its is
never installed. gvfs and any other package translating polkit policy
files have the same problem.

Export GETTEXTDATADIRS, the list of additional directories searched by
the gettext tools, so that the HOST_DIR of the current package is used,
as already done with PERL5LIB for host-intltool.

Fixes:
https://autobuild.buildroot.org/results/ce3524868e6a225b7b52e33bdc368773036d8d5e

Fixes: c20d31baf471 ("package/polkit: fix install of polkit.its")
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Tested on aarch64 with per-package directories: both udisks and gvfs fail
without this patch and build with it.

 package/Makefile.in | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/package/Makefile.in b/package/Makefile.in
index a55fdf8a7c..6f7d33a443 100644
--- a/package/Makefile.in
+++ b/package/Makefile.in
@@ -264,6 +264,12 @@ export PERL=$(shell which perl)
 # finds this perl module by exporting the proper value for PERL5LIB.
 export PERL5LIB=$(HOST_DIR)/lib/perl
 
+# msgfmt from host-gettext-gnu looks for ITS rules in the HOST_DIR it
+# was configured with. With per-package directories, that is the one of
+# host-gettext-gnu, which doesn't contain the rules installed by other
+# packages (e.g. polkit), so add the HOST_DIR of the current package.
+export GETTEXTDATADIRS=$(HOST_DIR)/share/gettext
+
 TARGET_MAKE_ENV = \
 	GIT_DIR=. \
 	PATH=$(BR_PATH)
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
