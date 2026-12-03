Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C211606A322
	for <buildroot@archiver.kernel.org>; Thu,  3 Dec 2026 21:45:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=ZyzSzhMt
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1DD6161ACA;
	Thu,  3 Dec 2026 21:45:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kiN8UAFd7mgP; Thu,  3 Dec 2026 21:45:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 301CC616FB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796334328;
	b=boxZWp7BhIDYy3dJRlD4mXMUBmMBGcMFCOfpWKqLZGe4aSQ44wfvEtzzN1SwhsUSfR3Z
	 m8BvFrvSNMXxuXBuxolqfyNClFRZjJsB9edLs5Ds76MIWjid9FbCSJIxea+ZsbV7gSdHI
	 EZ6RncfN/7+56W+xivaN+1ffvtZqR0kXlVu98gVO4b2PhEYAi7WqllBYk8WzzA19oJ3M0
	 PkN3UGFw7+LOh0ON0AohYkA8G2/BSbbutfNrTZ/Mg3CSmMa1Ds9ugcKTefQ/Kcj14jDh5
	 qsynRag8YX0eJxBNSlRb20ZFpbmxh+j4Zxu13s+3XrFkVUG1ahB+NPG2fe0H/SoMj9Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796334328;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:MIME-Version:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=V8W3uG87mrmdmiJgjvbB/esSS+BR9iVrCuNKusVPgyI=;
	b=Bo/gAeb11Vo9jvXRkHpeGP5Yn0InOdRab+AzRPTqtjDzpqY104WQDQQW/CT+srVNh4V+
	 CqBNofNiU7sHs1SCJYwpiIBN3n8cr/3nZD42lZTVUFZ0hCPn1dR/zMXA3U/TjWY06Rjw1
	 F+nIsz5DV0VEBpzRPOcD2cCbsPhCxdgUfEin46B14IrfFqkE0gVg+nNDAOFyakdFSw8Y+
	 A2A1mB4Q5sajU2KzNlimlakWmE5OODmUoXFGo8dvka0rbXuWmnj+QbjqSVnGXZTqeyd5s
	 8dH+Oh+oktfTDU9u5A4WbG5zVSf/eE4ZHI3NIuLoN7gSDixvbnw+aZvGTKqGO9isecw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796334328;
	bh=V8W3uG87mrmdmiJgjvbB/esSS+BR9iVrCuNKusVPgyI=;
	h=To:Cc:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:From;
	b=ZyzSzhMtja0hRBz41QPjWs6skIE3Luub5E/POVCyte8CKpxZnWEG71qHDhlnexxec
	 ElEKIl9ta1x3G3pSP21uB4+fbgagbfB/ok39Ii3WPANv+RtWF3trvRcSkR4QHCGEJi
	 HWbqV4qwZfROZIs1wBkMnnPGE15DoIxSia6iZL1jW3GfX2JmmwYWegnKwf7kE7KXMt
	 njFocdWJ9cxm5e4SbYDBcGuiPV7RZulYGxRugvAY/0TWMybVQI6mgSWPMiLnqjRJa9
	 sAzSssfpp23CXA/amO22Ap0l1wUWgUIBIDchaCsFSoDSKtaJGToDmUKOEFvmwl4L+H
	 CY7xMq5iX2u1w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 301CC616FB;
	Thu,  3 Dec 2026 21:45:28 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 25BAE2FF
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 21:45:27 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EB00D86355
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 21:45:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GerYIMBp-QkL for <buildroot@buildroot.org>;
 Thu,  3 Dec 2026 21:45:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7BB2E863FE
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.21;
 helo=mout.gmx.net; envelope-from=ps.report@gmx.net; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7BB2E863FE
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 21:45:24 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1796334322; mf=PHBzLnJlcG9ydEBnbXgubmV0Pg==;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.net;
 s=s31663417:rsa-sha256:ESMHbP3JhvmR1eTUh2YVhf2gbfmh
 TGBSvxr7awa8dgXIc3FD4bc4rIrkgxuJ+1aIWdJMfsw+Li7c+oIok+7EhfegWRcG0lBWtBl+Qhf
 WlMR6lWSPPLFFI+8CYh4oaGiXk7UScl0oVOI7tWfVIkLyzNhdste5sANAa3CErS+b3WoekDRCev
 DwAK4xhecr75tOzkHsDQT97aDvxhmhhaBU1o1Y01ss/sfiZK9YNfE5evCEoba8JQzJA0tFhgFgY
 cXvQ0yQFOCSAopoVgpevsyODcI3jEXcwkYDa3A1ADZnbL2rcGnbZdG05X4SVjLe4+v42XNV3+Nh
 rl2Lv1a7FeIztg==;
Message-Instance: m=1; h=sha256: 5kR/yG0XxRsmJKf5A0I0ApjdW821iBF4nPtPDKoEhZQ=:
 P3rr3l7na2UHRuF7mJw/CTcUHtAXiHT1kN3kEihMFrU=, sha512:
 pyxEHtsFltOrTCh6bPHvyobM1r498F6VvGR7rBEghUhxqrMrSc0Q1kR/xtF233HA037RgWk1a2JMmVWI4r9fsA==:
 xaZ1VHjm0lJc9kfnjnbpGkql16YYNgPdYhtrezWmTISmsIbkrC3rpYGk+YUW/0d2Ude79iGiVfYZCVDqs4rnaA==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MwfWU-1yOCLF1bcQ-00tnjF; Thu, 03
 Dec 2026 22:45:19 +0100
To: buildroot@buildroot.org
Cc: Bernd Kuhls <bernd@kuhls.net>, Eric Le Bihan <eric.le.bihan.dev@free.fr>,
 Fiona Klute <fiona.klute@gmx.de>, Norbert Lange <nolange79@gmail.com>,
 Sen Hastings <sen@hastings.org>, Peter Seiderer <ps.report@gmx.net>
Date: Thu,  3 Dec 2026 22:45:14 +0100
Message-ID: <20261203214515.2242827-1-ps.report@gmx.net>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:GB/MxsIVsW2LSA2RzseO8k/BqBodjtQv03YP0rKgf3MTV63VHvN
 hmKJXZl8FPQbMbamIY/zQzeyNY0cVT6V8EgjqDxafc7UoCB9NR8vRPaeS6n9Dta7LnIi50j
 sHvz4/QwwY2rLNqqTtKyre168foItSJYAtyL5XBjfigNzBgHzyWn3mo0zp8aYBS1NOhJBqu
 ORIWimfbCNze3MCaYWXdA==
UI-OutboundReport: notjunk:1;M01:P0:OfHu25q8aNQ=;zpOYg76VazljO+cem/WAJtKR78t
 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
Subject: [Buildroot] [PATCH v4 1/2] package/udev: move group 'clock' from
 package systemd to package udev
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Peter Seiderer via buildroot <buildroot@buildroot.org>
Reply-To: Peter Seiderer <ps.report@gmx.net>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-24.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

- move group 'clock' from package systemd to common udev package as it will be
  used by the upcoming eudev-3.3.0 (see [1], [2])

[1] https://github.com/eudev-project/eudev/commit/bce05987bfea5cda8060f59159becb7de7353a46
[2] https://github.com/eudev-project/eudev/commit/82956a47e9191f4c1d8a8ceacaeaf1a9d7581847

Signed-off-by: Peter Seiderer <ps.report@gmx.net>
---
 package/systemd/systemd.mk | 2 --
 package/udev/udev.mk       | 1 +
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/package/systemd/systemd.mk b/package/systemd/systemd.mk
index f5fa0920ef..937c419227 100644
--- a/package/systemd/systemd.mk
+++ b/package/systemd/systemd.mk
@@ -703,8 +703,6 @@ define SYSTEMD_PERMISSIONS
 endef
 
 define SYSTEMD_USERS
-	# udev user groups
-	- - clock -1 * - - - PTP and RTC device group
 	# systemd user groups
 	- - systemd-journal -1 * - - - Journal
 	$(SYSTEMD_REMOTE_USER)
diff --git a/package/udev/udev.mk b/package/udev/udev.mk
index 3518e874a5..507c1b8022 100644
--- a/package/udev/udev.mk
+++ b/package/udev/udev.mk
@@ -6,6 +6,7 @@
 
 # Required by default rules
 define UDEV_USERS
+	- - clock -1 * - - - RTC/PTP device group
 	- - input -1 * - - - Input device group
 	- - kvm -1 * - - - kvm nodes
 	- - render -1 * - - - DRI rendering nodes
-- 
2.56.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
