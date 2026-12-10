Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF12606A31A
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SVnw0ENy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wl2WLXF8
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1BC0182028;
	Thu, 10 Dec 2026 22:39:14 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 6z8J6xz0Enat; Thu, 10 Dec 2026 22:39:13 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 160A68201E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796942353;
	b=miNWNYoxzzJ9cIUcdkdD0ZQRciQpOLRTAARqAKmjbB5m35wJ34HbFMhYd05sbWEiidhk
	 5TxiFQRfsgWHkYObs0N7if5/uuJyjQpNV2BYrwquS5iZkXiK/WW1+M+ZRZY89b764Uqa/
	 Vic6+6i9Y+hGi3HZ9krSTCYjDHq7xjrEfGHUUlZyDFiNa/8kYtZylD/Q69skfKRP4a7EA
	 z/RuQHwPR49pPMOAvx2KVXDO2q9umwB9CDoFR6Xmeapzp6iKav47IsZ/knikTEPXHek+N
	 wvi1Q7ANe2HeiDtyMnehy6JN+pBJAESqdvFIyzXdIY8EITs6AVhnpQgCXPfecU6Tk7Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796942353;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Date:Message-ID:X-Mailer:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=QLk9mVbGTyV6aVDixL/cCLFIxZfU9Wj4e+h7GMO2IQ8=;
	b=W4nT14egGigbnZdi3SF8hQTrsznaWEyh66UTIw4A0n5M9XhEh1fqo7Dj28zxEKXu+9EW
	 r3Dhm61uaujtREetQ1V7494d7yqVZ5uUP9vx1ZXrH1ylKxSPb5ATSCc+i09N625iaI/Zr
	 XjVteVYf2dU+ZpssScIj1fEPkyQP746rIvR46gGQ2CPaEEyg7wAdSf3QmvYKMznlpqtBi
	 LKwI7pnOuYuedeDq1qaexU2wINuTm+gVMlJ3glYCQMrDWDtcPlU4gaTCRipvD76ncv+V7
	 q+W+26Lfg1hIvDKWZJKaU/QIqKOb3ytGe+iI4FkRvKw7/Fj5m4cAXl2tlj0dlr57wSg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796942353;
	bh=QLk9mVbGTyV6aVDixL/cCLFIxZfU9Wj4e+h7GMO2IQ8=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=SVnw0ENyPkjqEdA3zbiYJhk3jJ0lRKeL3MO6WSwj+/2KMESP5I2SF9f3XuEMrfny7
	 EiF4veczIw9aLwSYdG6wg7969GGFn0/H/cFFhcZVfOH3LpiO6c1jFYnxuoCXuZUA6G
	 RKY392hdHF7yZH22FuOW/Zpqzc9gUuTdm5ivxczPFH5YgIYPBU6gGizAlJ9LXXZLO5
	 7rVKbx0BioUzJWt6LQcdXo+/GN+uHXdkXsAcgqOtUf0LTCQ6iDk3l0GUhUS8Ezch/y
	 Oh1GYHrX0QUp2b3P0594W0TiSUVX+xqRf259kMok/kJQMn/t+EUTOJDqidKPLZe2lf
	 5COsEq0teykOw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 160A68201E;
	Thu, 10 Dec 2026 22:39:13 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 53E3AD3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:07 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 3811960B5E
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zOCQLQb_S3jd for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 22:39:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 5216B607D4
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32d; helo=mail-ot1-x32d.google.com;
 envelope-from=james.hilliard1@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=Wl2WLXF8
Received: from mail-ot1-x32d.google.com (mail-ot1-x32d.google.com
 [IPv6:2607:f8b0:4864:20::32d])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 5216B607D4
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 22:39:05 +0000 (UTC)
Received: by mail-ot1-x32d.google.com with SMTP id
 46e09a7af769-8643e92736eso35582a34.1
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 14:39:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796942345; x=1797547145; darn=buildroot.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=UBLJ97Ep4xtRu6PfjHxmCaq9sN2oQdP1YTR1uHbBDk4=;
 b=Wl2WLXF8t5Wgp7F5nBDQUoAcpvHdcTvy82iLvqlwAHD+62LNvKcsxVOoDw9pxuFBtZ
 WNMBo2t9K8WtDRJu7Uc+/6a2I3i4btsEVN6IabzIvLBjt7PGSmLGHFuD8YLkf/3ZfpOh
 C3P6eR/ya62GjNeCgBLcEE9fTDwRte7i8g3mnc+DeF2jTfmcEM+dZSSJEe05nckYPWG4
 dTOI4+cTd/UA2bicfcZ959Qss/CgTO4TG/4tM5SzdPPiQ9g0tSXF/yHpMqlvhMZcT7qa
 oKPW3FkjSd4WXp9PUWFyRduoFcXHhEd23MhVryWbLVcR0C4tMAZOdynmkOnC1nSPYuCc
 K8sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796942345; x=1797547145;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UBLJ97Ep4xtRu6PfjHxmCaq9sN2oQdP1YTR1uHbBDk4=;
 b=DP2nkbSqE4RQse33BJArFsw4l8pWLtMqEkgi932JL2OR4umB/vOHg3PHdkUfbkKUd/
 jENRUCAg70ITZKnuA7lCVIy5VRWSqr7HTKdxdaKSwUdhILh62IGOifKDOF2tkIU67LFN
 HXClDXNiyPSfsm2XX6rs0pTPowcuKHnh6wokIFW7FE8rpqbRd9x5h8xt7ZfsF8kxp2Dq
 T6DzOtrNByCXlzL1q+oBCoe/Blkd3cNDVu3w2qoWNzV6rnq3SdfU4ZgGsdDvBajI3leJ
 BGjYpauyWNSaNdpsHdAyeeEBWGyQxwRvnfwZl8gVWM5zaRwRIMbBGl4e8qOj7pSDZUqI
 Rjxg==
X-Gm-Message-State: APuU4Z/qtyz8/obSgOK98hhL9tuE7/5MdFel/HI8hsLPObN/WPkIiYP8
 YB9VNMunh107j+PELWYjRmnOk8FMkO0BvzSHWIZ82kXCQ7QJAPWZVVEO8X0B83oXNZg=
X-Gm-Gg: AZFdTZeNP5WO9joOm66nWMRKQYahtLBa58Eb3KWke6M80nxvFxp2/bPIcB11fD5dUeR
 orogt6T+T+STJ0/qdUJsujp8f4L3NJqn9+v4E0ns37Ii2YU/RxfeLcUYndLEGGWMPTM9iTfVfcT
 8ptmBO9cURvUiZB29jP/Z5nHjS2nsti8On++MnVm4TQ98zp/sOY5rKDn7WG+s0DoJUBLHkDvOqf
 cAGvIj5QkkjY/uzJJ4vmtXc7S0IB4z9o14lO8rfqSfccvuhEb42xQK0mTlv25WUjQR52WvsXfzp
 zPt7Cr0gIAu2bc9wp6/HYpV4NpNpQLiu2i4nP9t4VPKwE6Va+sJGTzT6u2pkcyOMKg7mzBMQmal
 hnd7yk1qPvcSJGJoxh5jBE6HVNTFUQIy3J2jLB0Rq6+kvPKdzVa0gBen6L8zcFfCelOaozQM3GV
 +S/WaNvgoTTJvsp0hlDjhHZSQqHwyKnLLGk0bfScS4XTCqoB7JpEbFsblgfJFwExvslcrZQF64c
 LFCyKYSBzoEoq5xO6kESo5OmeDZ/0SEOfRY+3oe0Si5eVFC77YkT5LLU1vceAVozpY08kVnSRNp
 cdxtOGIE/VoyulojPFay2KrY99g/z38FFOH9OxjkOy/nxm/8LfpcR7wpcdAKtXn3VXlrUmtEK7h
 4LVB2omwxBLI8UFc2eGkrU5bCCHVZ5F7X2yzC7HmgB1qQURGyL7eYF5FbYB1v6Wf81LshUQI/Mv
 8RUbS4MobkTmfFIASeLPI6OJPVs5tjf0hl3Ur9voRWfBOt/dy4TqGJN6V/GMgfpkjZ7ILhW5+oc
 VaIfbcwsNT9cmBCbAjAWBF+
X-Received: by 2002:a05:6830:2b20:b0:861:57d6:b2d8 with SMTP id
 46e09a7af769-8645bf3c33bmr1160788a34.15.1796942344919; 
 Thu, 10 Dec 2026 14:39:04 -0800 (PST)
Received: from james-x399.tailafd1a.ts.net (174-29-20-82.hlrn.qwest.net.
 [174.29.20.82]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8645db296basm216157a34.13.2026.12.10.14.39.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 14:39:04 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
To: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 15:37:30 -0700
Message-ID: <20261210223840.3536640-16-james.hilliard1@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: [Buildroot] [PATCH] package/python-jedi: bump to version 0.20.2
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: James Hilliard <james.hilliard1@gmail.com>,
 Fabrice Fontaine <fontaine.fabrice@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 package/python-jedi/python-jedi.hash | 4 ++--
 package/python-jedi/python-jedi.mk   | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/package/python-jedi/python-jedi.hash b/package/python-jedi/python-jedi.hash
index 282c6d1cb2..082a14db53 100644
--- a/package/python-jedi/python-jedi.hash
+++ b/package/python-jedi/python-jedi.hash
@@ -1,6 +1,6 @@
 # md5, sha256 from https://pypi.org/pypi/jedi/json
-md5  900ed4ef71909892977ceb449eb42b19  jedi-0.20.1.tar.gz
-sha256  2f71208c3f9c1bca057c0e90d3f272aba44ace88fc4067d7587e9e069331b7e5  jedi-0.20.1.tar.gz
+md5  6549e1b187d1a48e349b5edcaa5cf6d9  jedi-0.20.2.tar.gz
+sha256  51e9459f2384f89b4e5cf3da17f542bfaf83ff33291ff06ef675afdcbf2a8301  jedi-0.20.2.tar.gz
 # Locally computed sha256 checksums
 sha256  78e60cd0b8f28694f30195482c33d76908d846b0d15278deb7332aa22ba8e412  LICENSE.txt
 sha256  235e993965d399a25e7d493d25c8622f78718510884b9c051f1f1866b6f34e9d  jedi/third_party/django-stubs/LICENSE.txt
diff --git a/package/python-jedi/python-jedi.mk b/package/python-jedi/python-jedi.mk
index 2300bb2835..5566d74121 100644
--- a/package/python-jedi/python-jedi.mk
+++ b/package/python-jedi/python-jedi.mk
@@ -4,9 +4,9 @@
 #
 ################################################################################
 
-PYTHON_JEDI_VERSION = 0.20.1
+PYTHON_JEDI_VERSION = 0.20.2
 PYTHON_JEDI_SOURCE = jedi-$(PYTHON_JEDI_VERSION).tar.gz
-PYTHON_JEDI_SITE = https://files.pythonhosted.org/packages/a3/a4/4692ecd7fa700ac1066b1c1f6cadef60aa2e01e5e364710235137d823e0a
+PYTHON_JEDI_SITE = https://files.pythonhosted.org/packages/b2/3b/16f8642adbb40ed0ee706a59083cb34a7d99b4393ff34de87eea406eda43
 PYTHON_JEDI_SETUP_TYPE = setuptools
 PYTHON_JEDI_LICENSE = MIT, Apache-2.0 (typeshed)
 PYTHON_JEDI_LICENSE_FILES = LICENSE.txt jedi/third_party/django-stubs/LICENSE.txt jedi/third_party/typeshed/LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
