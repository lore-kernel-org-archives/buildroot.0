Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 768F7606A31A
	for <buildroot@archiver.kernel.org>; Fri, 11 Dec 2026 10:46:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=CSRaknL7;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=mUdp7kY7
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 51D8540B05;
	Fri, 11 Dec 2026 10:46:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id uimW0_CrXk_w; Fri, 11 Dec 2026 10:46:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1AFC240ADE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796986001;
	b=pYKPPJr3ZRsDPuoCnplnpCPrcl6+aY3f9oem3GtzzvWpu0FeIKPAZkSF+SIciK3iM2pa
	 h4vED5EUK325lP0cSfAw9YnXFMhuQHYJRUjxFh/s2owbpJ4IPjTZ+DQ3cMiADgN2xbkU0
	 vAAZtMhXA5eYgQ86ffdz5yYZB9OlwNl8gianNyxlLnPqkblk8Rhw+yqO3KyR6RWZ8aLj7
	 OJNtCwxwZNWfvQagrZLaG2bveic+BgCLaZNwG4nP5L5qJ89OuWp9riTdrkXimD1Il454x
	 qi4wZwuv7MQfLASEOHFoqWWJCd/oF/jNjLlmgMb1A6BtP6IvrNF/csLlw5mJEP2kzcA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796986001;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=LK84jydoyf2HJHBYEXURsH6VsFVHKOZ5lga6F1a/Eio=;
	b=oXg1H6BEHQ0x3W6JoHGBkSDDViBOlCMXm3ARuwrc/cKZa7f6Li8LPfB4SgJ7MbSAH4+N
	 cW0pPmQisxGLdH/MuwjI3Vo523B62bEzlEyw+NSXOm3n5IQMmGsKoL042riMqJInpX6sj
	 JE89tWd9BwE6nq00YbylXvB3N+RY7bTlkaT4JFX7HIiu63pMo1GEf98tDAVzR54f8996/
	 vWRI8nh26lhnej2LW67Qb9RwcKUvd4EGRb5WQ5j2Ej2wf5AYzUQpRnUcSfKdAImZBZY4e
	 NLoSm+ORlbkgATUAxIcNrKV+DtRsJWWKnZmctRJSjjrBDMclIxX181icykw0w3EK0cg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796986001;
	bh=LK84jydoyf2HJHBYEXURsH6VsFVHKOZ5lga6F1a/Eio=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=CSRaknL7lViT7YzEay6mAYISNs5/rjEtovKDEUJxC+Wz/jA8UJiBnHAzI6fS3oY3q
	 Z1WYqxogFGg/aIU+PR5SZffNmgjnP4b8chkHthdLLkZJQ6jk42F+7UL5HjSPK3jj55
	 wwfYESEWOtJzO8cnPGsh8w8zGqbbBOUtqKW+gTAnhgM9/+0j2bad9+yZ3Bc1vEdK52
	 YFI+b/kHNY2w1pR2aNbgFqw06s5HiRiyQzXQpuhncXZCh1DTzjifRQKOcw4ExQG1Ph
	 P4JpG6w9G/q9muQnQrm/Z2HqVxNhdmWek/wxAqYHOdSLM5MN1Dc8s+HySILUXBqnwX
	 gGbHnrkjQDCsQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1AFC240ADE;
	Fri, 11 Dec 2026 10:46:41 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id ACF252FF
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 10:46:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 8396360681
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 10:46:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RwqWmSpZieyN for <buildroot@buildroot.org>;
 Fri, 11 Dec 2026 10:46:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 818D160665
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.132
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.132;
 helo=smtpcmd12132.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=mUdp7kY7
Received: from smtpcmd12132.aruba.it (smtpcmd12132.aruba.it [62.149.156.132])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 818D160665
 for <buildroot@buildroot.org>; Fri, 11 Dec 2026 10:46:36 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id by93x6yOMV5J9by93xfGjX; Fri, 11 Dec 2026 11:46:33 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796985993; bh=ULTpela5LjEBQ9yqaUN8lmE1v/l//WdRV3RJ5vj7Ers=;
 h=From:To:Subject:Date:MIME-Version;
 b=mUdp7kY7++TlrVZX012OLDEXD7eoZtrn0Bzm3R29v15QeGwPllWqCYK0l6zcotL4j
 wmDA6YvRUY4JWHLfwWWTHEBbYxRprTwrF9xLh6JvdOMeXrNzxRZ9zMzF4UpFEpT3jN
 HmBK/n/icFYPrUuK3i6Ay8lNtqRqKIcul7s2XUuJLU5cFKJbvO2Bj6wdofwFIO5Tm1
 /bB4/UZc9grAir8LnMDDJ4y7Mp3YVnjZO/tEnqYlGsIyIfLCBKOUc8gBY8VYvsaQvC
 MnaFv1LD26jQ6Js8jkJQsrBpqv6yV2OPaccwxtxq0st4gfKiq4bEg9PPVx00LeykVI
 3dPaxZGHHmVLw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Peter Seiderer <ps.report@gmx.net>
Cc: buildroot@buildroot.org
Date: Fri, 11 Dec 2026 11:46:33 +0100
Message-ID: <20261211104633.1824282-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261103085245.57062-1-ps.report@gmx.net>
References: <20261103085245.57062-1-ps.report@gmx.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfHKaUa3DHkWdYGoQQ2wjnFaj/4fc+E+kxAp1QZXp0iPY1eBv3Jybhp6AaAkknssOcHKj7SUdRDQq47Lz0/moMZz7MyGCvDbJzUl8itNbjzkTBwcBgVVi
 wn2VIq7JuS+aCSKsrl2bzo5WCajHsSph3y9BRO/RGTQ0aIZHaiLnF9Kt+d4h6ROZwSxZyAibHTd4lpqpjYidoHpkYingzhg3++5UlBiCs2HKmyGMrPj5uU2J
 DwR+dJqRuRBeXMfGokc13Q==
Subject: Re: [Buildroot] [PATCH v4] package/libressl: bump version to 4.4.0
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Peter,

On 03/11/26, Peter Seiderer wrote:
> - bump version to 4.4.0 (for details see [1])

In the meantime LibreSSL 4.4.1 has been released (2026-11-11), with a
security fix on top of 4.4.0 [1]:

 * Security fix
   - Fix an out of bounds read that may happen during renegotiation in
     TLSv1.2.
 * Reliability fix
   - Fix TLS interoperability with peers sending more than 32 signature
     algorithms.

Can you please respin it as a security bump to 4.4.1? Only the version
and the hash need to change, the rest of your patch applies as is:

sha256  290cdf1b53c086255dc302f118b98602a444e9ae6d11e9bfdd8c9b1b60aa3a22  libressl-4.4.1.tar.gz

I've build-tested your v4 on current master, both as is (4.4.0) and
bumped to 4.4.1, with utils/test-pkg in the Buildroot CI docker image
(LibreSSL + its openssl binary). Both pass on all default toolchains,
including bootlin-aarch64-glibc-old where you hit the aarch64 asm
error:

  bootlin-armv5-uclibc       OK
  bootlin-armv7-glibc        OK
  bootlin-armv7m-uclibc      SKIPPED
  bootlin-x86-64-musl        OK
  br-arm-full-static         OK
  bootlin-aarch64-glibc-old  OK

Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

[1] https://ftp.openbsd.org/pub/OpenBSD/LibreSSL/libressl-4.4.1-relnotes.txt

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
