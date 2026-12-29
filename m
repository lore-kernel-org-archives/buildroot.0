Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CCBE606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 22:27:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XPLZ/Me7
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DB1D140597;
	Tue, 29 Dec 2026 22:27:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IMkTWfXlRjQb; Tue, 29 Dec 2026 22:27:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org E59C440598
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798583239;
	b=lHsMBLID9RclEXJRapncc0sUO9O+p8W5ndsg7km+yUjfBy1zEeWjl1v7rLADkDLqm7E/
	 VmxBfhY2Y+2a0KmTvd0PctX1IdgYeY2ojmBBbfxRwpiLZnygEKRf6Au/gqIG6AyOKGOzm
	 IZWRN0NfUPl2GGL9Vku7rMRQRgopHHqi5N/CT2OeTG3l4zmF23cwfJdXe8mIL2a4kvr8P
	 PFkW1rxYR1YD5hjiDokozAz51Ke01a8vrS259Ol1dcbHwhVj0RGJwKkytQk83dx5wW8/I
	 HxRCuEduaCm2M91niWje2FtlJki4JNacUoIbdhujWqKkTML91DNtWIC/QNan8S+uIlQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798583239;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Received:Date:To:Cc:Message-ID:References:MIME-Version:
	 Content-Disposition:In-Reply-To:X-Last-TLS-Session-Version:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=aZ7zD3HluMXnPzWVMlcUsDDB0o98iEgnz7KHZimWMM4=;
	b=XCTdt3dh2QdkPD+DNEH1BG9F1eUMqFcNmFDhRkC2v9OG39PiVIUKmM4sac0nohY4kaXh
	 uVtpYHm9x/dO8mMTnrPthAFZ0Wh9X4CNJlTK/+rBA3etvO+FIwF4SCWx8TADpP99GfsOL
	 Kj4Wox0+KoY2wtafmOZ+Ql2aLBygbOqDek+qdkFtWWPmFph4M6oWJxXC+A4A34jWIXUto
	 a8nX5kSPoM1uyJkU8Nj6pI/yJHW6fhtqmTvcY7Y1GTNNsdhvHE8ZkNWRLKxtf1Dohyi86
	 Uuw4X+EZ6l+ClwT5IqNuBTcyNTPH9WT/5NZ3fZ6W9uxu6fEVtKuruVymQ3sBT9xx3cA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798583239;
	bh=aZ7zD3HluMXnPzWVMlcUsDDB0o98iEgnz7KHZimWMM4=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=XPLZ/Me7M3Kv/lZpO3GVQO2v+TYjlp9/dXkxscUynjntIxOWI+X9z4aX4/4ToTSKk
	 WD04Ebe/sHM42fObpSv7FZ77ntZwD8izPqto6LYGMAs2wQF6WPQeZdJxNL90t8Ztbr
	 9xQ9tjGDf5/Tii4J/kbusKsiQhSqiftNekJL7J3gS48mhiYr+tBUvlHCUZN99AXYDT
	 L8u7BOqWjtb6Wz9bXox+Gt+0mNR3buDC3ZVvLwyh3jLq8aq3o3akNpsG6iDv+JWKOh
	 4HopIjz6WKNuj2UQJmmDeiQN78nMscRj+3tPUPDSUNUw2A67p6qrjjuJz/NxXF5BvE
	 +JWtXeTgXXZ7A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id E59C440598;
	Tue, 29 Dec 2026 22:27:18 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 4A80A760
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:27:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 30DFC40598
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:27:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id IUsyOGXJaMCb for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 22:27:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 3FF3440597
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=185.246.84.56;
 helo=smtpout-02.galae.net; envelope-from=thomas.petazzoni@bootlin.com;
 receiver=<UNKNOWN> 
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 3FF3440597
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 22:27:15 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-02.galae.net (Postfix) with ESMTPS id 431901A1CAA;
 Tue, 29 Dec 2026 22:27:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id EF4D4604CB;
 Tue, 29 Dec 2026 22:27:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 3570211550076; Tue, 29 Dec 2026 23:27:09 +0100 (CET)
Date: Tue, 29 Dec 2026 23:27:08 +0100
To: Michael Nosthoff <buildroot@heine.tech>
Cc: buildroot@buildroot.org
Message-ID: <azQzR7RiuXBfGe9z@windsurf>
References: <20261130201402.657202-1-buildroot@heine.tech>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261130201402.657202-1-buildroot@heine.tech>
X-Last-TLS-Session-Version: TLSv1.3
Subject: Re: [Buildroot] [PATCH] support/testing: add sdbus-cpp runtime test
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Michael,

On Mon, Nov 30, 2026 at 09:14:01PM +0100, Michael Nosthoff via buildroot wrote:
> Build a subset of the upstream integration tests in a test-only external package against the installed sdbus-c++ library. Run selected connection, method, signal and property tests using both event loops on an emulated systemd target.

Commit message should be wrapped at ~80 columns.

> diff --git a/support/testing/tests/package/br2-external/sdbus-cpp/package/sdbus-cpp-test/sdbus-cpp-test.mk b/support/testing/tests/package/br2-external/sdbus-cpp/package/sdbus-cpp-test/sdbus-cpp-test.mk
> new file mode 100644
> index 0000000000..500c446f9d
> --- /dev/null
> +++ b/support/testing/tests/package/br2-external/sdbus-cpp/package/sdbus-cpp-test/sdbus-cpp-test.mk
> @@ -0,0 +1,37 @@
> +################################################################################
> +#
> +# sdbus-cpp-test
> +#
> +################################################################################
> +
> +SDBUS_CPP_TEST_DEPENDENCIES = gtest sdbus-cpp
> +SDBUS_CPP_TEST_UPSTREAM_DIR = $(SDBUS_CPP_DIR)/tests/integrationtests
> +SDBUS_CPP_TEST_SOURCES = \
> +	DBusConnectionTests.cpp \
> +	DBusMethodsTests.cpp \
> +	DBusSignalsTests.cpp \
> +	DBusPropertiesTests.cpp \
> +	TestFixture.cpp \
> +	TestAdaptor.cpp \
> +	TestProxy.cpp \
> +	sdbus-c++-integration-tests.cpp

But aren't those tests compiled by sdbus-cpp if we build with
-DSDBUSCPP_BUILD_TESTS=ON ?

If so, then I would prefer to have a BR2_PACKAGE_SDBUS_CPP_TESTS
option in the sdbus-cpp package, that builds/installs tests, and this
test case would simply enable this option.
> +
> +define SDBUS_CPP_TEST_BUILD_CMDS
> +	$(TARGET_CXX) $(TARGET_CXXFLAGS) -std=c++20 -pthread \
> +		-DLIBSYSTEMD_VERSION=$(firstword $(subst ., ,$(SYSTEMD_VERSION))) \
> +		-DSDBUS_systemd \
> +		-I$(SDBUS_CPP_TEST_UPSTREAM_DIR)/dbus-api/gen-cpp \
> +		$(addprefix $(SDBUS_CPP_TEST_UPSTREAM_DIR)/,$(SDBUS_CPP_TEST_SOURCES)) \
> +		-o $(@D)/sdbus-c++-integration-tests \
> +		$(TARGET_LDFLAGS) -lsdbus-c++ -lgmock -lgtest -lsystemd

It would be a lot better than this fragile compilation command line
that will fail every now and then when sdbus-cpp will be updated.

Thanks!

Thomas
-- 
Thomas Petazzoni, co-owner and CEO, Bootlin
Embedded Linux and Kernel engineering and training
https://bootlin.com
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
