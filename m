Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB9EE606A324
	for <buildroot@archiver.kernel.org>; Tue, 15 Dec 2026 13:53:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=j/uhKQU4
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C62CB40B56;
	Tue, 15 Dec 2026 13:53:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id v2M9fHU0Zqti; Tue, 15 Dec 2026 13:53:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C3D1440B01
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797342785;
	b=AI5i02RyuV2pLCDDVRKC6wVWydKQMEGBj86nxqMd2r1MlvWozilLzeaGsv+kXDYs6xV+
	 D9aYCcL+sMB1Hq6qrWF20FZxfPOtlJiD9X5UER1rXOOsRYwB1FU9YlaH03HurzkFQc3Qr
	 3by+tCMDfeHzrf9lgt6Zpuv6M/+Xn3iCveR1bWPh8CCsJUCLw4BEYFMQFexi1sGiLjCsz
	 5S3cOzV5Ntn3BwitgrGi+/he/hY2BUPX0MZcKYiFp5YIlRumqM+OFN7178yo7geZmqfg/
	 Ta9YeUCtZhXwIhW8uZr+goMmxHpdHrdTR4gUE5pgF74uGNLWn122/Foqs0vJhkxWYjw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797342785;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:To:Cc:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Provags-ID:UI-OutboundReport:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Type:Content-Transfer-Encoding:
	 Errors-To:Sender;
	bh=vxptyk7vCWKTS3G4oZIRgPYwUPZqd54AzFcps7g4yBE=;
	b=HeS4plPT6UUKyGwyklXBq9pnX8f0ZnNADSpIU7gQTqXXETscW86RZEEwaiYw8zIS3Je/
	 V1ytV6pnADSiZ3mfEHpGZrhvFjpUvhcHgKzOXFmZi3+N3n+BgrE2s0jsBxwk0gvJJZ2mT
	 Id7i9b2kFyj2NVViQ39efPjOjutlBqw/ukh9ZUmaHZm5cGfZ5/kZs/ACp/pbSDjTSnHbE
	 flgz/IJbPO/UtPJBjN3Ex2/a2mP4kwCZ8k3c7x1i/Xqv7VUo4ONx3e2tMf9lVNKR3Basi
	 GK9qsGvgap1VtzyPMmWdx4ciEUX1UB+IRxwd/64qFEr3Vwwhfx8c3pJy5bLKNikEpkA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797342785;
	bh=vxptyk7vCWKTS3G4oZIRgPYwUPZqd54AzFcps7g4yBE=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=j/uhKQU44m4zclbGCES6SIySECgepVrk656W/Mun8rmzwz0bjo5Tk/gpVI4iRAKzf
	 02Do5MTS45neqwZw7+yt9NrYuzhsw0Cphe+tLxzRzwsqUR6RCZLj2f7ZZ1ZbWWBf3D
	 Ap2EF9ZA8bP9mr0akOmajLa3fLqzzVby6VlPd+woQBK5ocXmI8obyPXQDDT/Uvmq+m
	 BbDfus2kJrvRFQbSVQ00k0gBRtB+TY4c9zvpZPFHVCwkVRGQrB2UTsI85G4PUyQyuC
	 rOXafYNi3hvOK8tRH0uZrfj3h5O2cfjcw/RzTtPgGhgYzFBo+tz6zpttYtklxO04vO
	 YVgXsogaxK7sg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C3D1440B01;
	Tue, 15 Dec 2026 13:53:05 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id AC23E4AB
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 13:53:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8FEE840AAD
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 13:53:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AcfAUzp8Dx3l for <buildroot@buildroot.org>;
 Tue, 15 Dec 2026 13:53:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 86165405F3
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.20;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 86165405F3
 for <buildroot@buildroot.org>; Tue, 15 Dec 2026 13:53:01 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797342779; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:nTu/wNM2COx9pvoG++GbpchHbcjF
 CZyZuUY68G8Bl4+KTmMAlhWS3/QZHN7CRUN/sgm3qR3vsMpUZHb+w+ooKPzcXGllaLSoostCu/W
 WowCzGv24HADmtKhlSVycH6CL5sTn+LiP0KUuAMPdgcIW9K5gve+OD+nVDWAi0ZKqgyBxaB3381
 Krwx7uRQqs+N+d0ahuM6Swp/jP6EYT55np8UYmaxyzBLk+4YTjWEoHy/9Ee5uQTxt9G0zuvq4uX
 Ozwme+vldLEIWgtKaFbEuO26Jd98+pgT4lImpy0dRntrFONKHhFWuI6BgxuqC6/qaHKVKOigZA5
 p2lz0OxhTrJbdg==;
Message-Instance: m=1; h=sha256: M8M8+LITpH2Qf6uG/eEPVFern5Z8Ti+evXf7rS66oeU=:
 7ilNnNtduY5R7CuU5WRo685nYpjCZMJD2R1Vfa+k1xA=, sha512:
 pUefanSXvSXBK5t9KCSnIDMM4EpxsykrhLPE7XHzN2O6suWYTqWIu/GEbWm0TcscI+vJcBehbnIRjHfjFOKoXQ==:
 cmuE0Yd/ZdaBWb5J/FcUxFMTT1tHwa3GvKn9D/jFokxJJ5suSN2wrR/RHVndhIHdA6IxYjjAAj3aDtHp5JjWbg==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MNt0C-1y1cbz0YFk-00OFmW; Tue, 15
 Dec 2026 14:52:59 +0100
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Romain Naour <romain.naour@gmail.com>, Fiona Klute <fiona.klute@gmx.de>
Date: Tue, 15 Dec 2026 14:52:46 +0100
Message-ID: <20261215135247.1198535-3-fiona.klute@gmx.de>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215135247.1198535-1-fiona.klute@gmx.de>
References: <20261215135247.1198535-1-fiona.klute@gmx.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Provags-ID: V03:K1:hmFcy0ASGDoLaoetC7+vBvvEObaKi1hxCUZn3ktcFWbvtoZzbQC
 N1uejmL+VjaJ5dt1hPnKf1SJZGuvyO7yiAtZKTakHJSLoGWlilHXAt7t+U78O89JYGvn73U
 qQGJujjf/BusWyBVz483p7MCOXOJrxlQ84sMe4A1GWpFR/dzKJCRb8R09OPfAPqcuvaDdsp
 xbROiKTYuTpnfWiYOaqQg==
UI-OutboundReport: notjunk:1;M01:P0:QZ8Ciqplrgw=;Xfo7ZndP5qP2Osvx9Hp07baXdsl
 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
 jETsshx7k0kDdu4
Subject: [Buildroot] [PATCH 2/3] Makefile: build SDK archive in a
 reproducible way
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Fiona Klute via buildroot <buildroot@buildroot.org>
Reply-To: Fiona Klute <fiona.klute@gmx.de>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The mk_tar_gz function in support/download/helpers already exists to
build reproducible source archives, reuse it for the SDK archive.
SOURCE_DATE_EPOCH is only set if the build is configured with
BR2_REPRODUCIBLE=y, use the current time otherwise.

Signed-off-by: Fiona Klute <fiona.klute@gmx.de>
---
 Makefile | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)
diff --git a/Makefile b/Makefile
index 4a45cd2a2b..c8cd90c7a9 100644
--- a/Makefile
+++ b/Makefile
@@ -627,10 +627,13 @@ sdk: prepare-sdk $(BR2_TAR_HOST_DEPENDENCY)
 	@$(call MESSAGE,"Generating SDK tarball")
 	$(if $(BR2_SDK_PREFIX),,$(error BR2_SDK_PREFIX can not be empty))
 	$(Q)mkdir -p $(BINARIES_DIR)
-	$(TAR) czf "$(BINARIES_DIR)/$(BR2_SDK_PREFIX).tar.gz" \
-		--owner=0 --group=0 --numeric-owner \
-		--transform='s#^$(patsubst /%,%,$(HOST_DIR))#$(BR2_SDK_PREFIX)#' \
-		-C / $(patsubst /%,%,$(HOST_DIR))
+	. $(TOPDIR)/support/download/helpers; \
+	cd $(BUILD_DIR); \
+	TAR="$(TAR)" \
+	mk_tar_gz $(HOST_DIR) \
+		"$(BR2_SDK_PREFIX)" \
+		@$(or $(SOURCE_DATE_EPOCH),$(shell date +%s)) \
+		"$(BINARIES_DIR)/$(BR2_SDK_PREFIX).tar.gz"
 
 RSYNC_VCS_EXCLUSIONS = \
 	--exclude .svn --exclude .git --exclude .hg --exclude .bzr \
-- 
2.55.0
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
