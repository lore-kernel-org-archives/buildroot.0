Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23465606A681
	for <buildroot@archiver.kernel.org>; Thu, 10 Dec 2026 16:33:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HGFfLWUo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Nb4kK6Pc
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id F193860B16;
	Thu, 10 Dec 2026 16:33:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wuucpMltKdqu; Thu, 10 Dec 2026 16:33:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org EE38760B24
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796920410;
	b=C5t58EZhl3vtYchhN9nW5OyMJdZJ3vxrpaya6nbKruGSkgPRfkfcbCsnTUlCKFtMkxyV
	 JdgVgZbPLs2y2yyKjdXg5r3cOKUCFHoEoi+PY42d8kElUrLWdvZXse8GruY2c6cGgG2U+
	 SDaq3c9jlMHucwvSD1PoI4ytzRzjOS2LPMJVUIIzmpz9zIft8IWicr8uQxzJi2yWKBD+6
	 szk/dYgHk6Hiyznr/2ylpjBsCDXHBlpDm6tnJhKo3vJk2FqJmxSUV5IoRzlEIr2GqXbUt
	 Kln0g40eMCYAhFCLJLav8xiuQmYKwnzBhixtFFqc67qXX4FRCf/BGDmGI8HSXsOwoWQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796920410;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=A62qUemgcGwGIvm72r4yliisASt74fTCn90gdpMN9s0=;
	b=a6M5nY1wQFE67LDOcBtrhlKGlroWZxeXqiDjEVoyNxQPbqta75Bp8AAUixc/F4LHseoN
	 UONVESA+D0Hcqm5m0gsDfcuwmRbEZR/yEb93RNGHRYH8kbuuE0cFJB2lo/K5ZBgnxVLoY
	 oruIekE65rArl3Ni9MNthL0JxGRRvNpzkzbYhDjw0V0mMQdXFpjwG5OzW022dcRIs6tHe
	 Teetghw9Pcju9ydeMa/zB+qp7k/BF7rYmbPIMkXc2hhc9ZNPkQLzLWP5WJR1/NhwCZXzy
	 FdAS8RPFZUfhNKFE+Drr8/37Q/KVJuTjTF7Y8ASDGhI2cAH47ImD1RH5LKxux6Qy53g==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796920410;
	bh=A62qUemgcGwGIvm72r4yliisASt74fTCn90gdpMN9s0=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HGFfLWUoyFIVWxsEf7XrV2tOqrMixsikzWyRwM3NZighlAPcrhfmR3pYVP8K4KMrU
	 Kx+OAKouDf9iIGOvtWfo049ojiPJuDOURHN2lQit1LnHu9YK8Zi2dg3T4UK5d54f/r
	 J+Vu9Qn36JuP2ymEFgZDsDJ1zmnwNPIUUzYKfoa15U47bbLPjoQrToXJ125UvVBR6W
	 4CSuj545Oq/2hayKjLEZEZpCeTZdD3TzlceI808j88gQdzY65vfS9KWrvsaAe5TLrJ
	 fej/3b242BaT2feB/bsILYwISiQXSl5Tv4hgFMKUzzhNnAdad+21lRmTofD0hs3NJQ
	 DuZFAQ2f3z1MA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EE38760B24;
	Thu, 10 Dec 2026 16:33:29 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id D14F62FF
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 16:33:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id B73A3400A8
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 16:33:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 7bSZkrgdjVmU for <buildroot@buildroot.org>;
 Thu, 10 Dec 2026 16:33:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org BF570400A7
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.155.132
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.155.132;
 helo=smtpdh18-1.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=Nb4kK6Pc
Received: from smtpdh18-1.aruba.it (smtpdh18-1.aruba.it [62.149.155.132])
 by smtp2.osuosl.org (Postfix) with ESMTPS id BF570400A7
 for <buildroot@buildroot.org>; Thu, 10 Dec 2026 16:33:23 +0000 (UTC)
Received: from localhost.localdomain ([95.249.253.35])
 by Aruba SMTP with ESMTPSA
 id bh57xBd2IFYYXbh57x512U; Thu, 10 Dec 2026 17:33:21 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1796920401; bh=/+s1hUnpGq/4vRIdQLjR5hy/hp1+Jglmztm5qSBrCXc=;
 h=From:To:Subject:Date:MIME-Version;
 b=Nb4kK6PcC978pEJuPOxvSl6+QicpgZYowzIO6ANt/40sDMSBPBucgoMx9YXmuKv2A
 G0jg4oAq4ZAv8pAFRJ+SyJsB4KjVUrcmHTe8KvTJr5IwSXHMT3gtM5AJlhDbqhLdJd
 NpE9h/v3CSiJd6veaIeE4kT4OJPvCEtOZ1q/5A+okAWGLKqciZJ+wz6gqciYCR6FrK
 64E5kgCRtdLVQW2Tr8EmxXmQw5vhgsVB1CFaR8KxJaE2Axsm0rXiUD86VJTXuERhl8
 8ZZF73rPvH974Dl1lC6U/B1P0eysecuxcvgx2qRXLyUIKTeSFksP+3pIR/ueymbreq
 cJdaRYNb5pixg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Thomas Devoogdt <thomas@devoogdt.com>
Cc: buildroot@buildroot.org,
	"Yann E . MORIN" <yann.morin@orange.com>
Date: Thu, 10 Dec 2026 17:33:21 +0100
Message-ID: <20261210163321.2561767-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260208200216.3008154-1-thomas@devoogdt.com>
References: <20260208200216.3008154-1-thomas@devoogdt.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfFkZk1MSx9SJW0Hi076ON7T+Aq4sFSWtRBZxKkuU4debQvqcBQ+ocfHr24lLWMarsq0CurdQY7dqTqwNXbNDEU+hton+LnvzZcM0qlovWHOIXc1TZYEe
 XZqFXggVKmojdWFJprjCA2Mz0UXx6vUHDoy4rZ0YmGxGDtgrjbAhuPmbKViKbWykYD/fN1Jv3a0IzVi+hvzyCiq8HRSUsoHayLWb9g34pjVQwkbbyhvL83pg
 xWjYBQf+XU99V1TynS9qdd/DG7aw7YDGLRIPdf4Hk/8Nq5mLDaG8DDDcuvZiZY7L
Subject: Re: [Buildroot] [PATCH v1] package/yq: disable CGO to fix
 cross-compilation failures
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thomas,

On 08/02/26, Thomas Devoogdt wrote:
> The errors occur because yq doesn't actually require CGO - it's a pure Go
> application with no C dependencies. However, the Go toolchain was attempting
> to use CGO during cross-compilation, leading to unresolved symbols.

The root cause was not yq, but the failing autobuilder config having
BR2_DEBUG_3=y. Go's internal linker did not handle the -g3 debug macro
sections of the cgo objects. Just before the relocation errors the log
shows:

  loadelf: ...: sym#64 ("wm4.0.fdc998feffe7c259e44c18cae915217a"):
  ignoring symbol in section 1 (".group") (type 0)

This is Go issue [1]. It hit every cgo-enabled golang package, and it
has been fixed in the meantime:

- commit ec8f1b03e6 ("package/go: decrease debug level for CGO
  linking") worked around it by passing -g2 instead of -g3 in
  CGO_CFLAGS;
- commit 798741f4dc ("package/go: new major version 1.27") dropped the
  workaround again, since Go 1.27 contains the upstream fix.

I've build-tested current master (Go 1.27.4, yq 4.49.2) in the
Buildroot CI docker image, without your patch, with a config close to
the autobuilder one: s390x z13 glibc, BR2_ENABLE_DEBUG=y, BR2_DEBUG_3=y,
BR2_OPTIMIZE_0=y, host-go-bin. yq builds with CGO_ENABLED=1 and no
loadelf warnings. aarch64 with BR2_DEBUG_3=y builds as well.

So I think this patch is no longer needed and can be dropped. Disabling
CGO for yq is still harmless and matches upstream's goreleaser config,
but then the commit log should not say it fixes this build failure.

[1] https://github.com/golang/go/issues/77436

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
