Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFB09606A681
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 18:10:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=AjtYdlMM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=ERFgH9Fo
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id CF1C960B0F;
	Thu, 10 Dec 2026 18:10:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 82Bei5Koi1sy; Thu, 10 Dec 2026 18:10:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 82FC760B27
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796926232;
	b=j5SJIkJUUFOFemTtONdvRA3btaffk4hHCw3ncZLCBBREXm0w5Mpic3HaeM1FFGg0eZnD
	 vZkQ+7uFMcGvoymyg3g+G08SsfTP5QjQuDUWleBqV5H5rEGpZy1ub560ALY1OA/P2vB3D
	 R8AYntPFqpBeKcG5NrLfl1pzxMDVNUiHomXU4aNHQSYHZ0FNpL8JwqV64TeLJCUJihhbT
	 6bIE7quGKZzuihV4zwXouxE8umYrhB5yr4yuLvd61QzAeaWJpxMt1MdcQubXNRuEx/t3E
	 kZFD0SE2nVjCLTGpWxZGlAicrAP6KjSrX7H31wZn6SBZeKMmgQZT/nr7Q3vFcYAovpw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796926232;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=9O25EZu6wnuFHpmmT262G+BDbE2QXdxIdxz2lRxoN1o=;
	b=CbxMyp3GizzpSgHmJ8fh2imo6zmLwPHKVRMMz31ZCvv2DCVJsAfMxSP7Kky3Q1GzrVZw
	 gp7phmEWUkSsf8zwvbd8MSGMjm1XHQYkKffX8Ev7jR/ILejs0cdkvDSb84x/yP6zRRVmq
	 ahrwApIvfSDLXTN3q6hi+q3xycw1Isk7G6uLi09paUFcsMsGDsTS0b4ZLwFm7nw+zVtTT
	 ViwvXrb5aRtw66P0ZAFeBtLPdTwXBECq0kYwv1djAhSsjZid0CrBstGJbr+sCwHzmZyc2
	 CKY2NXK7uBl9fIZeEUCnPV28LxJ58rGEiIrqWTdcx4oyJKBoUMlaOl4ZB6cUsC0zitA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796926232;
	bh=9O25EZu6wnuFHpmmT262G+BDbE2QXdxIdxz2lRxoN1o=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AjtYdlMMumK47hcOfsE/jV2PTNB/Btjw2i8HtxR7F4DnLfLxD+6NhJDPcIT2wp17X
	 vuGhwM6AIw3YU3S/UYBYr84KzFbRqJr08wDuTZXEMkElDer4xXOB62Qz02W/M+D7zh
	 tn2ZL0U2xMBx4EKIKVKvfSaJ8V6U/5M6trH+YecVdB6iRq0DGEjMQCB3p573SXoxjd
	 GYv/jjAaYb5fNuyPLk+5K6lRxO6b6sWQJJYtwKOT63HA82vq3Nvyar9Ga6QpZnFWd2
	 CRG0DuYBxdbYvJC3H2gMszqWzMwbz+cQmgFTdkMVPwREG0fMvnFXzxqxwHABtr8Y6n
	 ph8a46apTTyPQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 82FC760B27;
	Thu, 10 Dec 2026 18:10:32 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9C38776E
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 18:10:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 819CD820B3
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 18:10:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5YXtyPktmmkQ for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 18:10:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E7B98820A8
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.116
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.116;
 helo=smtpcmd11116.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=ERFgH9Fo
Received: from smtpcmd11116.aruba.it (smtpcmd11116.aruba.it [62.149.156.116])
 by smtp1.osuosl.org (Postfix) with ESMTPS id E7B98820A8
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 18:10:28 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id bib3xffCH6VShbib4xYjQh; Thu, 10 Dec 2026 19:10:26 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796926226; bh=bnl5WZkw60noG5faZWIL5bCahOxDhZcMjXMua+y+4P8=;
 h=From:To:Subject:Date:MIME-Version;
 b=ERFgH9FoXrdrEE6ZMpNRrj+0O+HJWSMwAPfEYC1tRa58SI5WNcHOu9j7oJrZ77J4J
 1FKIlqIBUVM+FxAmXtJJpkm4OsIG+es8yk/Qt31E2aS6ideVNuShXl4w6nw6ZQKX7u
 mTwdqPnhqJOZQzIxOqFN9y+jTcmHNpokhxlla9X/bW+IzGWt8BcM9jyVVDwQ9WxxP+
 fiteObWT4CQrcOwzqe/7lLtALGtetCcX/a74LMKupLGbtBQn+VTtvpuosN59LEubZm
 OEGx8UobJGaD/aPgQpmNB/jxlMX9JeUiVXBd/3dox1t3o70s4mfJ5nqnPyIwhs4eA+
 4LwuHxt/nQVtA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Andreas Ziegler <br015@umbiko.net>
Cc: buildroot@buildroot.org
Date: Thu, 10 Dec 2026 19:10:25 +0100
Message-ID: <20261210181025.2305072-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20250404095000.2957868-1-br015@umbiko.net>
References: <20250404095000.2957868-1-br015@umbiko.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfB8t+rw4SM/rMGfTUVxwPeYnsfgK/Jg+JV6oyE+A6iRejW8xQ6lfnTTHVEOyc6vwjdU6YWNgISqFnhys67TVENClNIWkj5vaWXxPRlambo+kSA0QIsCo
 hHwPE2+9HYjyQnv4QrMRgZDSeO2zQ30sXoSMB9GYWuOTypsVmX3UwpD74WqfWiUtH6T3Uh5aNYPucS6TwHsEmfuiV08yoVyvsZpjlEsjFUrTizZodhONq9ph
 08C/rwRH+lqNx1gITwN7ng==
Subject: Re: [Buildroot] [PATCH 1/1] package/openssl: static build w/
 libgcrypt: prevent selection of libressl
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
X-Spam-Status: No, score=-7.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andreas,

On 04/04/25, Andreas Ziegler wrote:
> Both libgcrypt and libressl export symbols sha3_update and sha3_final, that 
> cannot be hidden in static builds and cause linker errors:

I've checked that this is still the case on current master (libgcrypt
1.12.3, libressl 4.3.4). libgcrypt's random/jitterentropy-sha3.c still
defines global sha3_update()/sha3_final(), and libressl's
crypto/sha/sha3.c defines them too.

> +	# multiple definition of symbols in statically linked libraries
> +	depends on !(BR2_PACKAGE_LIBGCRYPT && BR2_STATIC_LIBS)

This works, but it forbids LibreSSL for any static configuration that
has libgcrypt, even when no package links both (the failure is in mpd,
which uses both). libgcrypt is selected by quite a few packages, and
when that happens the openssl choice silently falls back to libopenssl.

An alternative would be to keep both and build libgcrypt without the
jitter entropy source in that case:

  ifeq ($(BR2_STATIC_LIBS)$(BR2_PACKAGE_LIBRESSL),yy)
  LIBGCRYPT_CONF_OPTS += --disable-jent-support
  endif

I've build-tested all three on current master in the Buildroot CI
docker image, x86_64 musl, BR2_STATIC_LIBS=y, libcurl with the openssl
backend, mpd with qobuz (which selects libgcrypt):

- master with LibreSSL: reproduces the failure,
    rndjent.c: multiple definition of `sha3_update'
    rndjent.c: multiple definition of `sha3_final'
- with your patch: LibreSSL is dropped, libopenssl is used and mpd
  builds
- master with LibreSSL plus the --disable-jent-support hunk above:
  configure reports "Try using jitter entropy: no", libgcrypt.a no
  longer exports sha3_*, and mpd builds with LibreSSL

That avoids the clash without restricting the choice, at the cost of
one entropy source in libgcrypt's RNG (it still has the getrandom()
based one). What do you think?

The real bug is in libgcrypt, and it would be good to report it there:
random/rndjent.c defines JENT_PRIVATE_COMPILE ("Tell jitterentropy*
that all functions shall be static") before including
jitterentropy-sha3.c, but sha3_update()/sha3_final() there are still
declared without the static marker, so they leak into libgcrypt.a.

If you prefer to keep the depends on, please add a comment under the
openssl choice, so users understand why LibreSSL disappears, and
please remove the trailing whitespace in the commit log.

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
