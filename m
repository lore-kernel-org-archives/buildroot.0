Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7168606A338
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 19:15:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=j4RPhbm3
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B83E36062C;
	Sun, 27 Dec 2026 19:15:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7H6uk5fOmWJy; Sun, 27 Dec 2026 19:15:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org E5F9F60616
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798398950;
	b=Fj3q8z+hpnzDd+xt35VhRBzjMfEiUueH0IAXkE/RiI1cUlX3z9LY0vLe+EcLYffkwYvm
	 JyIeQVLUEAPrRrzq5FjfYqdoI9Qen2P1uDnAW/JE7KH1pIBiy4/epIZhcZxp3N15HUOre
	 LHWe3cHAaM+4leUlbehbWccUmQ2vMwd7JxyVmQBG2uirHT1l6Dhmka/cai2CjIi/G55qB
	 8i5L4tTb7TecBd0kOBB0Zror0mMiHedfbQ0Myzr/pFTTMpTaNt36IHIgiO/x0qM6S/ESR
	 Jgj8j8mm+crAccFtkBgR5qQUeB/uVHJLP9iKic6vke8pza/3qVUnShs1hwqzqq+1PPg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798398950;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Date:Message-Id:X-Mailer:MIME-Version:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=LCxN/CliMRuqskqOZ2Ieiv5gxX9GkqDfc/IPqI/uiZ4=;
	b=HDRvLUmuOGdQ310yhC2szC4UEBf3dVdt375ewu1m4uubnElLPy99My8sleqRSigrO1yH
	 CKqHHXP3GY+jV/ZBcjjxvPsjtvkCVKi9jtt0/UN5FFzOsrEeSjN/OWR6BhrMQ0SywA3WF
	 lyUpgbdJuqRUfFS3e9CKWRrl0X3M45Ju6bl9BE15ij3QKFTO8qr61O1ZdjjoxIr9dNB2i
	 NsWxYygUOgn1HfzZZVAWC/vOGXMJyeSn6T3aHWxw6s0xtrbchFzkY+f/B+piep5lQuWtW
	 /PuT6OOK8vIPes6U/UOSvpi03A0iw7ect2ZKZRG15cYZLT7D23mUZc/mEgmbgRoL6sg==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798398950;
	bh=LCxN/CliMRuqskqOZ2Ieiv5gxX9GkqDfc/IPqI/uiZ4=;
	h=To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:List-Post:
	 List-Help:List-Subscribe:From:Reply-To:Cc:From;
	b=j4RPhbm3kIbTVh7Yq4UplmlvRO2AS+LZ8L+sFbB8Z+/YVbJOsjSnufWzFVvcnR1mc
	 A5V0w8kFu+rj5EKaL8+UFac/10q4hbL+7WR7YSBvwOnzYo0uOBOTUzRGjJbfwDG7gr
	 bd5ovWO9pikRsfwdpHfwvoj2S6LspEQ9msEDydCOtIrHF6wkXH61VwR89rQ3sAzDgN
	 ArZAQTcVlsY0aERqmSAojwbu21590iyjHlJ9ET/39novF9L66qRESAgoUpUBEu73UG
	 A48dqVXpRufm+npqh4dQhEXo3jkhHp6cwm33YhfYiQPGXEFIQxSa+GTnhumL7+cKDx
	 hu8zXCpiLPS7w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id E5F9F60616;
	Sun, 27 Dec 2026 19:15:49 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id A40BF2A8
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 19:15:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 89E3B60615
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 19:15:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GTGsZ2OykaFo for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 19:15:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 74D8460616
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::532; helo=mail-ed1-x532.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ed1-x532.google.com (mail-ed1-x532.google.com
 [IPv6:2a00:1450:4864:20::532])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 74D8460616
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 19:15:46 +0000 (UTC)
Received: by mail-ed1-x532.google.com with SMTP id
 4fb4d7f45d1cf-6baa6f27904so5307292a12.0
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 11:15:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798398944; x=1799003744;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=vwm0zEZ6cTlnPb4izgfNmkM/36V3zP4diL2OvbKGTME=;
 b=pY6l9jHe38nX+aA92nZ43kaoOYcu2czCbz4tCzWuR+bxecWqj+8dltEEzHau3MO+zh
 QE4XenQ15NRB9o3e65+AjZ9GQ1YM2O+8kFjw9Xziss6R4wb47MCzLp54eXd5JwzqJN88
 YSpYMQ5wrLsvwgCrtw2Xt97F8K1xDzOH0C3IdtR7x5xyCrpSI3jT2hLRNasuIy50kveB
 jcZaviSlqallDiLSdshS5+3Cg1fa23/2S5BWbYzfcGFLiXUnM0HHjA9saV3Y+uZI2dwA
 n/HTx9q+ICeYgCPlSAQq7hXbP9iAE3SQK3s3zaX7geoFWkydyL//npG8trj2FhekgDXa
 zS6w==
X-Gm-Message-State: AB4q+uFurDkk/Nyq8/iCIYH3xKC/Z8StYQKYOy/z3N9zwyVW1+qIQN+N
 ISwPRJ4hGLy4oi9bVAoZyoGdrjtXgabHNNLT7du53nOofgFUU775f037Yb/2Zw==
X-Gm-Gg: AZFdTZfsYQr6ke42WtIjH7olgLwaby9xaaUNPBYX0nWU1Hji7sB3rvheVM3j0DJLgYA
 LLgyxy9t5z1JiKQcHQitCEFy6f/cNPAuNY3mGwslDHWPLT/tjYcCS4yfW1qD+BBQaNydbqZu5wk
 krHncReIIDkFAKwkHUsm3L8mQY2MKgoGqy/VMCbt8gdQcf0QmDK+sk1ao9bpMvYSqDBd1wOwjaZ
 G6pjKl1Hts4KJKbf66tMVxNWGqL7MARiUlp4itM97BU5Y/30tIUfy9utNendsRB1K5FNqJO9d8u
 00UuXEHNqNTFzpPB634che71GcdehjSiYGiI2mxM550lJNOXU3TJf7BGXkYB68VuBDnjI8BWDvG
 0HKdbk7mgOkH0x7sESzeSSDa8NgkaTGCbllbMypDWmrEQhY6EwXNYHfCCWYZ1ZlFIWgMhRiZLRg
 msEbI5ad/PhimPqH1fW0j4sseY78fwpYadnKyV9ohJPVAz/NRuz4bNzYjGrKPT3dEmLr+X5snHJ
 NUCMwwr4j+4/lIgHvTcF6OIlDtFLlND86ey/v30JtfEc6SKm0n3xf8Lj4wro7qg9nWyPWKmhMLR
 IRX+SBHLXVFGQ9DqGCklXcaUB0aBlFcI6YPVVshzlaCFVwxDTqBSvIFAIEjaruxB974lYir4lig
 S9NCkUIMKI+/N/qxR4MLQE0oHBI2WuA==
X-Received: by 2002:a05:6402:3511:b0:6d3:d8b9:f92a with SMTP id
 4fb4d7f45d1cf-6d3d8ba0130mr8225675a12.37.1798398943884; 
 Sun, 27 Dec 2026 11:15:43 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 4fb4d7f45d1cf-6d15ff4d300sm6226439a12.32.2026.12.27.11.15.43
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 27 Dec 2026 11:15:43 -0800 (PST)
To: buildroot@buildroot.org
Date: Sun, 27 Dec 2026 20:15:42 +0100
Message-Id: <20261227191542.1479533-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/ndisc6: download from the archive
 directory
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Yegor Yefremov via buildroot <buildroot@buildroot.org>
Reply-To: Yegor Yefremov <yegorslists@googlemail.com>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

remlab.net removes older releases from the top-level directory, which
breaks the download after each new upstream release, but archive/ has
all releases, including the current one, so use it.

Suggested-by: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yegor Yefremov <yegorslists@googlemail.com>
---
 package/ndisc6/ndisc6.mk | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/package/ndisc6/ndisc6.mk b/package/ndisc6/ndisc6.mk
index 1c548bfabf..d076943594 100644
--- a/package/ndisc6/ndisc6.mk
+++ b/package/ndisc6/ndisc6.mk
@@ -6,7 +6,9 @@
 
 NDISC6_VERSION = 1.0.9
 NDISC6_SOURCE = ndisc6-$(NDISC6_VERSION).tar.bz2
-NDISC6_SITE = https://www.remlab.net/files/ndisc6
+# Older releases are removed from the top-level directory, archive/ has
+# all of them, including the current one
+NDISC6_SITE = https://www.remlab.net/files/ndisc6/archive
 NDISC6_CONF_ENV = CC="$(TARGET_CC) -std=c11" LIBS=$(TARGET_NLS_LIBS)
 NDISC6_CONF_OPTS = --disable-rpath --disable-suid-install
 NDISC6_LICENSE = GPL-2.0 or GPL-3.0
-- 
2.34.1

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
