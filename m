Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0CAD606A33E
	for <buildroot@archiver.kernel.org>; Thu,  3 Dec 2026 13:52:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Nf2kGTtP;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=Yqh9sovV
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id B905440A98;
	Thu,  3 Dec 2026 13:52:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ngv0HKdO89c1; Thu,  3 Dec 2026 13:52:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7D11840A7E
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796305924;
	b=cDXK1cVNNM67Aw2oypBWDuYgaH2M7UqfE0QCg9MA7oJrOw3HcT/XTKUfZBl9UOB5GdF8
	 gptgUQSxWx7FfBdEBQfOJvEgxZHdDUew0m7HD1AJYvIklj2uIUkpMg/VwKL5NXsA4WbzA
	 aDLlPEft1tiD3wC9vIXAhvtaceb3Stbmi0VvQefR/QpxafoqqULHonIkfQ3YzInGh4lWs
	 agAPe22FEE0TMHvsC19FB5mkiDTc+2WX+qiMrfMJtPAdB/blSnc14yhSuDOMPyrJN4Pxk
	 8acgK3Rz1B0auS2MgbWQ0/qeE0OyOPRTCtKJ+QbJg3xWKCltHBkCyybZIq5Brv154Gw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796305924;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 Date:Message-ID:X-Mailer:MIME-Version:X-MIME-Autoconverted:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=5XoAIiZrmTvy5aBpMR96YP7GNk6RwzEAaQH8Nv3DVnU=;
	b=qCOVP33by22dwD7/EtzhBmhqkL/r1TmMhl1+nM7xXi8Eai12uQgIhk+orL470oJvbI3p
	 jJHCo3QGxJQpM/mEgneQXs03ZDXJsuZCzhYa/ISDibdTF5N2+5nYfEHDRh0yKBCj9zBwR
	 YnjVY3t3DlI5Zq4ZO3SYIHRljoSbze1n3sMb2JDJH/HUFzhynNVRv8DncAXp1M1uLzc7A
	 q7v5S/7z/jKCR5u62d8pX0OQ2rFBgztpMgajgKq0j8j1OzARIVJb0kJN8B09f2aYJqg15
	 TxC2psRZ47fLbcR6Nwxw7mxWyN56klLa6gjQ55XEfux1ygdOZpmXCO0upLCLVKqETeQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796305924;
	bh=5XoAIiZrmTvy5aBpMR96YP7GNk6RwzEAaQH8Nv3DVnU=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Cc:From;
	b=Nf2kGTtPW7klzuxPMmfUKbkWLdC9q6UjqGAFgeOF2RFmuIhPSbrE1que75Neu46Rd
	 6WtQ1by7eZ7URYcJvp5/o9XLkPRDGF76j8pd/5gLvJ9grijlMQA2m65AR3MBv3aEAV
	 yyatygYAfuVMjNJGm7vBWsvIxITH+FPZKgwfFwZxIMbInyFc0L35IjWCqBwMtSAkCJ
	 X9awh5ZIT8/u+P9ytNfP5PEj9K5O0bOwVaHFViKr04pywU9CR+6p2+kxN6loQPvV23
	 dPGbCdSB+yeQyu+jxhkBvZ6x59se3skWYCCz61ellNFWhuAjXIqLh81+ONu5FNhlsC
	 ZJIGdu6Lpg8Dg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7D11840A7E;
	Thu,  3 Dec 2026 13:52:04 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 6E0782FF
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 13:52:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 542686179E
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 13:52:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2TG9I6X5O5oe for <buildroot@buildroot.org>;
 Thu,  3 Dec 2026 13:52:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org E6668616B4
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peko@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail1 header.b=Yqh9sovV
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp3.osuosl.org (Postfix) with ESMTPS id E6668616B4
 for <buildroot@buildroot.org>; Thu,  3 Dec 2026 13:52:00 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=Yqh9sovVtasB7dKxO1hR0AXBMSi4SiHtWTpOL8Nq7RDz5CbMwA7Dncx0JKQPsn1E6a5+nInXSr754hpyjivwDlrJ0fGd+txzx8nB5c/7Kx0Tou6top7Ql7oPlY/TpSfBvTtY6JoHrTspShR+L4b1uszl9Od6NuHo2Mfjs2P8mvSLHYR6bZKcuBpG47vWVw5SovjGKjxqoyRTMHfQFRr2gtsiBeMURob/ahqj0qHOA6cEmnaipLfEx07HxOTrAZH4I5ezQS42/Jm1lB9H1WJ8seGkZXYyKUibDBqPqrPdJ7Cc3Idtzihg97aa91cN6x6sOH82agL5PFhUZdPAAjxewA==;
 s=purelymail1; d=purelymail.com; v=1;
 bh=W6f/oWSe8POdhjTisNId6knpXiwmsZWuWeofmrQCp0g=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1850803180; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Thu, 03 Dec 2026 13:51:57 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peko@dell.be.48ers.dk>) id 1xZ7E4-00000007H5X-10hE;
 Thu, 03 Dec 2026 14:51:56 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: buildroot@buildroot.org
Date: Thu,  3 Dec 2026 14:51:52 +0100
Message-ID: <20261203135153.1733951-1-peter@korsgaard.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Subject: [Buildroot] [PATCH] package/openldap: drop outdated libnss support
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: David Bender <codehero@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Openldap no longer accepts --with-tls=moznss:

checking configure arguments... configure: error: bad value moznss for --with-tls

This was dropped in openldap 2.5.0-alpha with commit a019e7fe1a6e ("ITS#9207
- Remove MozNSS code and documentation"):

https://github.com/openldap/openldap/commit/a019e7fe1a6e5c6621bbe66cec94a81825a5686d

Fixes:
https://autobuild.buildroot.net/results/461aac1ccd7ae2b9e44254eed1d2c375bff357a0/

Signed-off-by: Peter Korsgaard <peter@korsgaard.com>
---
 package/openldap/openldap.mk | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/package/openldap/openldap.mk b/package/openldap/openldap.mk
index b29cd384ef..4d1854b95e 100644
--- a/package/openldap/openldap.mk
+++ b/package/openldap/openldap.mk
@@ -20,12 +20,6 @@ OPENLDAP_DEPENDENCIES += openssl
 else ifeq ($(BR2_PACKAGE_GNUTLS),y)
 OPENLDAP_TLS = gnutls
 OPENLDAP_DEPENDENCIES += gnutls
-else ifeq ($(BR2_PACKAGE_LIBNSS),y)
-OPENLDAP_TLS = moznss
-OPENLDAP_DEPENDENCIES += libnss
-OPENLDAP_CPPFLAGS = \
-	-I$(STAGING_DIR)/usr/include/nss \
-	-I$(STAGING_DIR)/usr/include/nspr
 else
 OPENLDAP_TLS = no
 endif
-- 
2.47.3

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
