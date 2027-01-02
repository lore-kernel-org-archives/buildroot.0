Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A63CA606A31F
	for <buildroot@archiver.kernel.org>; Sat,  2 Jan 2027 09:33:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HTlkhOXh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256 header.s=kas202611250045 header.b=PuaLMIYH
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 46B394069D;
	Sat,  2 Jan 2027 09:33:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id yfvqPaMpNENz; Sat,  2 Jan 2027 09:33:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 258C1403EB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798882413;
	b=G1bc+WwSQCOo9C/Z4t1NuNx3qbWwdiwbBjEkEeEscipe7HxQFV0Q1OG0kZuvQqeNK4Vf
	 oymUbT0qJHFhhHuuWopRMaNDvoaX4VNBLSj7J8kNUcynKlwl2uMi4CcJMEKZUHYa4Zdep
	 L6xqpiwES+moKz35UsBF/kK3qeBQgTEUJ+Xn0LOfDTu1SXeh6kERF1e9VUK7hxDDmcNVy
	 Dc2n/EDf1Azm4JloNWVgaknMkqMpKr7qaJrM6KDrcoCpMzjRd8dqLyixoUzoQ3u6WJiE1
	 ZPmlCMbawcf+Dx60N+0Rc3tPPp3yCqZQ9Cvwx7vcz7dKnwnXwwpPmG8bgWOB2s77UJA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798882413;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-KAS-Sym:Received:Received:From:To:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Spamd-Bar:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=IshlPPI313NeiwDLE+lqqIqb6FsTJu99LOmkthuKcRc=;
	b=kUeSEBjuYKPTJXojTZSsNfwmJ1v+2Lm6m1P2E2MbgLmdjnCweLSCyS4a/k8N26LHcwja
	 Dh8rBBvvLJvVwAtQygRBxExd1XazAaDD+4Khab17wunESeZ1A94r7TRL4AdU+JwhFkxBa
	 2RqLP1/J6tejBr1juo4zeEIr+MIzVLxyZN0U3ZhzNuv5Dk52Rzb+/uPBFUoYHDLkeMOKe
	 pwMKCGNs3XhxUy8AkuMxndYE2ipky1ya1vXqfrdjxq9HWrisWREY0o0cPQMOWOHJEDm7I
	 d0mFfW0tSXsp01p7GqgyVFO9bht2fYv3d0o4RO9+rQyDeQ2KnVHYOUQgA3oxaJJRB0Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798882413;
	bh=IshlPPI313NeiwDLE+lqqIqb6FsTJu99LOmkthuKcRc=;
	h=From:To:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=HTlkhOXhH5sNSe1mMV+g7sXWXoqZKN8HwWdg4JlJu2qCu5w+D7KBCN70sNj0pbcty
	 1kf0MgQNiPn7gjZwlJaz9Jbe0p9CoxoAFda6FmdQKEbkjFPz7UggdR9Yi+4wP2WCxW
	 MqhT0iOYVdzeRasuQrA8LUeyh6RlJKN+/I1CIDHeobAJfyGqcKXQt+ZobL6HxItBZ1
	 1rl5PMUt/o0njqpjv1A9ZbwVViT0t1IR7LcfAahVpGLmIxf6v1XKqASsQyFNyx0Nyh
	 CapQXs3BiEKOCUM2aE4+HIQkqNasfSKJw/2zLU1QxCoRfNDBedj++5F8dbETwMgMnm
	 l/QaZ9qQUlRSg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 258C1403EB;
	Sat,  2 Jan 2027 09:33:33 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3A2C2D7
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 09:33:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 205A380A7B
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 09:33:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id e36JvODc5nxs for <buildroot@buildroot.org>;
 Sat,  2 Jan 2027 09:33:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org D099180965
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=85.13.140.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=85.13.140.57;
 helo=dd20012.kasserver.com; envelope-from=bernd@kuhls.net; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=kuhls.net
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kuhls.net header.i=@kuhls.net header.a=rsa-sha256
 header.s=kas202611250045 header.b=PuaLMIYH
Received: from dd20012.kasserver.com (dd20012.kasserver.com [85.13.140.57])
 by smtp1.osuosl.org (Postfix) with ESMTPS id D099180965
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 09:33:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kuhls.net;
 s=kas202611250045; t=1798882407;
 bh=oO8z9flVeUiwUBdU46oIUcxiyzqYZ4+1X6Rn9ZMwxgQ=;
 h=From:To:Subject:Date:From;
 b=PuaLMIYHtR8gLrL7Eh707n7Jl6YIPdEIFd3h6V7oYPqFaIY9ovje6reuhkUv4uszW
 2FWiawyrMqi5VyH2KLf5H5HiA1Er+568Ob/asLhyJLkZAj7PnDuFvGl3cvQ/sGl/Io
 WMSBxKcr+GSPGBt3eHHn6g378WGP6yzNzje9qgZg30/+/ad318otMnUHUwUqcS/xek
 3adw2E7EZWO9WnlW13jTAb5GtHPb05+zErPDcOr8+7wB60fDLprErU0EodQwVAOXF4
 V56cgkMi9kxywG0zrCfriiZ3P1WMDKSDpafSOPIjnKrhy9HRDnyfNStl4XkFzDtj24
 I1vKQ5n9QfURw==
X-KAS-Sym: v3:f51bdf72230551df:aQtbLMutGkoL1aqo/IkHfZQ/Xo0Ds/5vtZIMSAKAMb7JJ
 5u975I9/ycXYuq8Jix+I4/AFN5qE0H5Tem7k4RFdjNhy0jJtMBbdxEWzfuY32bfv10uf9f5xlOk
 hzPKtPYbzkLJJ/TdBfXKIV1yM6Lf3XHNIMorE1ZBbcHViOpMOIYjTAuIzSs9ubRrdub0ceMF5E3
 wVk6crlENrwlfCyYZV2A+gilSVd8iP+HoXKd8v/VIXZnxj5KQsSy+qceUww77N3A5t5N2RMfd/l
 dfdaFlDH229ZBskizFFuEb/1nMoURTMHOVMY1rr+vf03XLWCRNNb1xX7Vui2UVkqWqaKdgkw==:
 OIurURKRGowJqV7PRbRQ7RR3SbOoV3+24+Jmt/GPcW65Fy+MrXO/xjSwMyPsxH2QAvfNZF9zEU5
 2i58jz/USZunMDKdwKYtERmk8cI829Qney7qUp6a6kLQ9ZurfV1DfIcgb42bkmzCr5cWlRtpRQi
 h/kFCuhJGebSv9zOe62OyQKmwfxeLqlbrYBdPt0oyFxxVW7p8R6JW06SsnCU+TDCvSQyR+DyezF
 5BrjgUWfHXVfyhp1tdrEmjJO+l9oSLUz9JjxbKBY+/Wp5OWnQxB/ZhhpCOeo3PWvDZ+viejA0OY
 X+YJt4QDbDCAUhW/GsE4h+J30SytjHlB0c0Mw42JhloqBj7iWOcdr04lA1I1vL6i3QhmILFxDsX
 wyhm6dxgiCwfM5qhnmLn+N0Ldbh1OV5e4OE/ypZjWgIMBsRD5u3h8icBWhSYvJXM/+y+R3c9fEV
 PtGsnI0SPWgOF/71y8DI9L5lhp0bmxaLfYMf47ub16F7OdRMBfd7G4WkstJTSqvUA9sUz2CHvaa
 sf32NEnoX/E9EB8CudKgf7516ny1DV83o5GMr0a53cfzI4xChvmhIp0OHjC1ZDRRo4t+oSiTqz9
 /fk=
Received: from fli4l.lan.fli4l (p5b3a0afa.dip0.t-ipconnect.de [91.58.10.250])
 by dd20012.kasserver.com (Postfix) with ESMTPSA id 68432A4C17CB
 for <buildroot@buildroot.org>; Sat,  2 Jan 2027 10:33:27 +0100 (CET)
Received: from bruckner.lan.fli4l ([192.168.1.1]:54672)
 by fli4l.lan.fli4l with esmtp (Exim 4.100.4)
 (envelope-from <bernd@kuhls.net>) id 1xjvUN-000000001zy-0ahv
 for buildroot@buildroot.org; Sat, 02 Jan 2027 10:33:27 +0100
From: Bernd Kuhls <bernd@kuhls.net>
To: buildroot@buildroot.org
Date: Sat,  2 Jan 2027 10:33:27 +0100
Message-ID: <20270102093327.38968-1-bernd@kuhls.net>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Spamd-Bar: /
Subject: [Buildroot] [PATCH 1/1] package/utfcpp: bump version to 5.0.2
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

https://github.com/nemtrif/utfcpp/releases/tag/v5.0.2
https://github.com/nemtrif/utfcpp/releases/tag/v5.0.1
https://github.com/nemtrif/utfcpp/releases/tag/v5.0.0

Signed-off-by: Bernd Kuhls <bernd@kuhls.net>
---
Gitlab pipelines passed:
https://gitlab.com/bkuhls/buildroot/-/commits/fd2a2507c3d7476baaf3c88845c66750c259070a

 package/utfcpp/utfcpp.hash | 2 +-
 package/utfcpp/utfcpp.mk   | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/package/utfcpp/utfcpp.hash b/package/utfcpp/utfcpp.hash
index 9b3fa18330..864109e8f8 100644
--- a/package/utfcpp/utfcpp.hash
+++ b/package/utfcpp/utfcpp.hash
@@ -1,3 +1,3 @@
 # Locally calculated
-sha256  6d6a5493a111884cc085ee31babfe6d9960c8fb08fc80a64852eaeea8323dbc1  utfcpp-4.2.1.tar.gz
+sha256  45513ca4a755cdefcf15f72bb56c27974bc6aa35fe0bb8803f2aae39360cb2b0  utfcpp-5.0.2.tar.gz
 sha256  c9bff75738922193e67fa726fa225535870d2aa1059f91452c411736284ad566  LICENSE
diff --git a/package/utfcpp/utfcpp.mk b/package/utfcpp/utfcpp.mk
index e839261600..be9827e8a3 100644
--- a/package/utfcpp/utfcpp.mk
+++ b/package/utfcpp/utfcpp.mk
@@ -4,7 +4,7 @@
 #
 ################################################################################
 
-UTFCPP_VERSION = 4.2.1
+UTFCPP_VERSION = 5.0.2
 UTFCPP_SITE = $(call github,nemtrif,utfcpp,v$(UTFCPP_VERSION))
 UTFCPP_LICENSE = BSL-1.0
 UTFCPP_LICENSE_FILES = LICENSE
-- 
2.53.0

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
