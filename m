Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3EC2606A31C
	for <buildroot@archiver.kernel.org>; Sun, 29 Nov 2026 11:59:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=gbNMTQYu;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=q+/SBNQ8
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B4BAC605EC;
	Sun, 29 Nov 2026 11:59:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YbLpB_3Ed4US; Sun, 29 Nov 2026 11:59:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B66E9605EE
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795953580;
	b=gekppDmnPfv/0d2MngP7dzXA7DK1G7nqV0PoiR6X06hiPu2lH9f7KToST7EHSZZr7P8b
	 NPXCG48NrWEGJcDKjvr5W9GsxqzA9dN+K/R0OXADrwVZ9R1L5VjFuUNoTmY92WKKajyg+
	 ZPLJm1PPN1yozKN17pDafpo5zx7T4/GJa5YwmhK1C93Gq5HLPGDej9p3SvVZrzJop9gf9
	 1XSWqg5+/UiE54I8fvZHNcj70/29Fe4WReRYeGvEAbPD3TPM5QDe95+zh758L8RJakptf
	 vTJtSsEmsTdH+EfB/ol7v+IPvMTtPzUhs7CroUxFB4bvSL8xlaXRSgBTkvhNOS3cf5Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795953580;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Feedback-ID:X-Pm-Original-To:Received:Received:From:To:
	 In-Reply-To:References:Date:Message-ID:User-Agent:MIME-Version:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:Cc:
	 Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=V9uFs6Bm45wXWt89DrUNXygQI4sDbf4yQhI9XiAT8mA=;
	b=j4puiImmg6CVKLujfGT0ukkdoHmDtc/Kpqd8gVkr72Sf9pPtacGxoO2xxdXMc2tZWHsQ
	 2eJ+5YhucoJ+UlZFv3yzj3zGRtWDerlWxwRWSoijcoKbpLW/SYNCk8PxJ+LqL+oJlLKRE
	 O+1eIVWFxr+ORWBdNQE4MdmezV3fdwbY42da/5LGBkBD+dJvvkVbmTVJEko7eVhfJCu1z
	 DwzjwR26KXOhwXwdy6D1k+eHDnzHJ/ul1PH2cPTR5UnRAJ4GGuEcTd9pBsQTtlSJmzf/U
	 Qo5ngd8UR3omXNF0k0UBbJIIyQL0RmwdqQGYpefNhhwPJ5EAIk+5tlVN3ti5JAVgb2A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1795953580;
	bh=V9uFs6Bm45wXWt89DrUNXygQI4sDbf4yQhI9XiAT8mA=;
	h=From:To:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Cc:From;
	b=gbNMTQYuWjixrCeEbrcPbKVROiaymTCqp0dm0mHzzl6xPjpNwXBBb/iNjCoRVawkJ
	 kTOsmAhKf9KaqoIEcAI/nyEBAB4TNVwCPGq933gf9Uzr3UIx77qMwKmRzjHiPZEfZr
	 8igD1BqIe0TIKuuEKOMaHgTForl53MSEuUY9ClXXmv1a3AAiS2edUP1saSPZw/D2io
	 gWZnwrCET8RzBxOgSZTy8+whl+qEGTSMEJxLdY7g4L84M6mwYPaeNMoZcwFAfDCGEI
	 5OZqi/UeLV9A/N/UK8hbZvBfCzOogcWVzjxBnxGXxACxbHUGqL2bHLCCpa6cXxswzd
	 kauuVikdtsAJA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B66E9605EE;
	Sun, 29 Nov 2026 11:59:40 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 732F33C0
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 11:59:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 597CF40343
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 11:59:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ehKXpdJMIOH5 for <buildroot@buildroot.org>;
 Sun, 29 Nov 2026 11:59:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B732A403A9
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=34.202.193.197
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=34.202.193.197;
 helo=sendmail.purelymail.com; envelope-from=peter@korsgaard.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=korsgaard.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=purelymail.com header.i=@purelymail.com
 header.a=rsa-sha256 header.s=purelymail3 header.b=q+/SBNQ8
Received: from sendmail.purelymail.com (sendmail.purelymail.com
 [34.202.193.197])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B732A403A9
 for <buildroot@buildroot.org>; Sun, 29 Nov 2026 11:59:37 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=q+/SBNQ8lqh41gK1qNeb6C4pnydSyz6ypa3DpvqajFfmY5wbM31Q8EhlU1SJ1u4rV57SO7QThTiLeNzPhiIMxtlE2Q6pA8FFXdx8w9g9HL6q91jK1Val8IKA/gEVjrociPbVF1mYbuihe4Cs5/RpWK8QmeQ4hl+FmatpFpjXwRFzzk0ie7BjUNu4PWe+ppT6tDiSzartVyFTD2kqMtW/iv1jfaQrds4mJcUi7Jtr2vhMbQesaikuoAu11UqwwzgTiRwWcfLWQBE6QDfBCguTcNrya3L6JdV6myNpnZGQvj5kFUNSZOWTnZl9dPqdf8zrKFglvM4zOgl8FfueZnIhOQ==;
 s=purelymail3; d=purelymail.com; v=1;
 bh=XbeMU1Ym5uWaA2AbOjNi/iHdLMif9pckQJn8+j4BU70=;
 h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID; 
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: buildroot@buildroot.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -738982011; 
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Sun, 29 Nov 2026 11:59:34 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
 (envelope-from <peter@korsgaard.com>) id 1xXdZ7-00000001crR-2QUr;
 Sun, 29 Nov 2026 12:59:33 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Yegor Yefremov via buildroot <buildroot@buildroot.org>
In-Reply-To: <20261127045420.1541484-1-yegorslists@googlemail.com> (Yegor
 Yefremov via buildroot's message of "Fri, 27 Nov 2026 05:54:20 +0100")
References: <20261127045420.1541484-1-yegorslists@googlemail.com>
Date: Sun, 29 Nov 2026 12:59:33 +0100
Message-ID: <87wlpv7sre.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v2] package/libroxml: switch to GitHub
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Cc: Fabrice Fontaine <fontaine.fabrice@gmail.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Yegor" == Yegor Yefremov via buildroot <buildroot@buildroot.org> writes:

 > download.libroxml.net is broken: it serves a certificate for
 > *.blunderer.org and answers every request with an HTTP 500 error, so the
 > download fails:

 >   HSTS in effect for download.libroxml.net:80
 >   [0] Downloading 'https://download.libroxml.net/pool/v3.x/libroxml-3.0.2.tar.gz' ...
 >   HTTP ERROR response 500  [https://download.libroxml.net/pool/v3.x/libroxml-3.0.2.tar.gz]

 > Fetch the 3.0.2 sources from the upstream GitHub repository instead,
 > which the libroxml homepage links to. Apart from the generated autotools
 > files, their content is identical to the release tarball, so autoreconf
 > the package. configure.ac uses PKG_CHECK_MODULES (for the optional
 > fuse helper), so add host-pkgconf to provide pkg.m4.

This issue seems to be resolved upstream in the mean time:

curl -v https://download.libroxml.net/pool/v3.x/libroxml-3.0.2.tar.gz
* Host download.libroxml.net:443 was resolved.
* IPv6: (none)
* IPv4: 5.135.157.10
*   Trying 5.135.157.10:443...
* ALPN: curl offers h2,http/1.1
* TLSv1.3 (OUT), TLS handshake, Client hello (1):
*  CAfile: /etc/ssl/certs/ca-certificates.crt
*  CApath: /etc/ssl/certs
* TLSv1.3 (IN), TLS handshake, Server hello (2):
* TLSv1.3 (IN), TLS change cipher, Change cipher spec (1):
* TLSv1.3 (IN), TLS handshake, Encrypted Extensions (8):
* TLSv1.3 (IN), TLS handshake, Certificate (11):
* TLSv1.3 (IN), TLS handshake, CERT verify (15):
* TLSv1.3 (IN), TLS handshake, Finished (20):
* TLSv1.3 (OUT), TLS change cipher, Change cipher spec (1):
* TLSv1.3 (OUT), TLS handshake, Finished (20):
* SSL connection using TLSv1.3 / TLS_AES_256_GCM_SHA384 / X25519MLKEM768 / RSASSA-PSS
* ALPN: server accepted h2
* Server certificate:
*  subject: CN=*.blunderer.org
*  start date: Nov 15 16:21:22 2026 GMT
*  expire date: Feb 13 16:21:21 2027 GMT
*  subjectAltName: host "download.libroxml.net" matched cert's "*.libroxml.net"
*  issuer: C=US; O=Let's Encrypt; CN=YR2
*  SSL certificate verify ok.
*   Certificate level 0: Public key type RSA (2048/112 Bits/secBits), signed using sha256WithRSAEncryption
*   Certificate level 1: Public key type RSA (2048/112 Bits/secBits), signed using sha256WithRSAEncryption
*   Certificate level 2: Public key type RSA (4096/152 Bits/secBits), signed using sha256WithRSAEncryption
*   Certificate level 3: Public key type RSA (4096/152 Bits/secBits), signed using sha256WithRSAEncryption
* Connected to download.libroxml.net (5.135.157.10) port 443
* using HTTP/2
* [HTTP/2] [1] OPENED stream for https://download.libroxml.net/pool/v3.x/libroxml-3.0.2.tar.gz
* [HTTP/2] [1] [:method: GET]
* [HTTP/2] [1] [:scheme: https]
* [HTTP/2] [1] [:authority: download.libroxml.net]
* [HTTP/2] [1] [:path: /pool/v3.x/libroxml-3.0.2.tar.gz]
* [HTTP/2] [1] [user-agent: curl/8.14.1]
* [HTTP/2] [1] [accept: */*]
> GET /pool/v3.x/libroxml-3.0.2.tar.gz HTTP/2
> Host: download.libroxml.net
> User-Agent: curl/8.14.1
> Accept: */*
>
* Request completely sent off
* TLSv1.3 (IN), TLS handshake, Newsession Ticket (4):
* TLSv1.3 (IN), TLS handshake, Newsession Ticket (4):
< HTTP/2 200
< server: nginx
< date: Sun, 29 Nov 2026 11:58:06 GMT
< content-type: application/octet-stream
< content-length: 568991
< content-description: File Transfer
< content-disposition: attachment; filename=libroxml-3.0.2.tar.gz
< content-transfer-encoding: binary
< expires: 0
< cache-control: must-revalidate, post-check=0, pre-check=0
< pragma: public
< strict-transport-security: max-age=31536000
< x-content-type-options: nosniff
< x-frame-options: SAMEORIGIN
< referrer-policy: strict-origin-when-cross-origin

So I've marked this patch as superseeded.

-- 
Bye, Peter Korsgaard
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
