Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2407606A320
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 15:45:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XymGWDqR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=nldfx6F/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7F1B16060D;
	Sat, 26 Dec 2026 15:45:58 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Tg-ojND9-aBl; Sat, 26 Dec 2026 15:45:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org AACA360616
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798299957;
	b=BgDbhXu891dZjwSHULHmxG9o4nYPho3GA7gZSUEFzMNLG97QCE49sJLbSz2hxT1OjFS3
	 /ADt+WCcYTaMW2hwfhlgyfirADpw7/RlKBY2k267UlUhxufHbptE1dikyZi97TCJcPfNJ
	 lCSMlCkOlva6s3OiXGsRKWJa2QSUyYGC28tsHoYNk+5BCT9Nbv7/T21hNM1x+xWKC3sAP
	 yxWtOA8SCN5rpCpB4woqiLhAadGhTpAbgj3ReoWqg9pxi4WyfylJnvBycS9COQFBOfJH5
	 i7BOAUMGPSEkRKBg2vgYkVgoyEbkAKRom8TIqOXHS+RuD352iudSDT0OmMDjJczIdWw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798299957;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=azf6bdQYkotwzNRbvfwcKHVuoc7p7YcAxnhf8OJF6cc=;
	b=cFksIHWKFSqtwJze8IOsBT1sdCz9kNXkPrKKl61e5bBEgJco9DzhB8DGVtzzWWgtYjoZ
	 7QWjHOYdqBayCHfho4hOvWStjbVARRq94tILXL6fHDgF9JzbkX/BmofcO6Z3+vz7iE2xF
	 0DZzZgrhBsiUqpc0M0ClRyao9J6GdZkuLHoFc2RC4qp93bUxgGMjZBIF9dMo0e+GwPeIk
	 QIk46adtz9CSeH3IKdoBRWQkC9szo5qp/NjtDca0w4RUnTdrhhiqCr4T019+s3yXakZ8s
	 O4r/6N1nDTDjxx7tWEZa3jrGbVQiQVG2x/PtXQVC7/q7z+LtGQQ6h4n/u56qyYEtLmA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798299957;
	bh=azf6bdQYkotwzNRbvfwcKHVuoc7p7YcAxnhf8OJF6cc=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XymGWDqRkMhugYenKuiXWOd2LYoyniHXy9UuUY8G87BKIf5CKn9pHOk1QdZI//77Z
	 ML8MiiCu3tSifbQrRD311fm538XIDPPehaxhTxxZT1XQXFLb1oI0b96tu437yMWqKY
	 Yk0RCUh9gnyUVpyBcd/ZSKQ43W23hbW8Yos3zTcxO3/Ur2d9duks6qEyPX8umnzniu
	 Rqc5ioPXmeV8/VQccA7bU4ScTpupGX3nAtl9sCZctq/2WqjIjKxfevmCjLB+EOKPF5
	 GCX0xtuIl/rpFVHRiBF56VijQMnxZ6iBJd1zr/zvzzFYxOTc9dtJ2hGati1HeNYckD
	 YNabiEhT5osZw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id AACA360616;
	Sat, 26 Dec 2026 15:45:57 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 98C1E75
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:55 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7EB6F80C7E
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rMZ1oT3mB3Yx for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 15:45:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org B144D8098A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=nldfx6F/
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp1.osuosl.org (Postfix) with ESMTPS id B144D8098A
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 15:45:54 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hTxxx8D2Fct6mhTxyxIZyE; Sat, 26 Dec 2026 16:45:54 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798299954; bh=aMPZOfbFmDnh5JzJvEtUusSnq+UGzCelERb/PrDc0qY=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=nldfx6F/M4owraWyxQuAk4sVSz8ZeFCEgsKrb/uEolIf3pJR743uikGLvBzFWcjpu
 JkzDxWP8hv2rKO68yJAHRbfPR3EqXb7IlK2fdrjYj4DeNscbTNObTSC0J5TOgqTISB
 2JBvkkqiU/AJLf2cxoqSFiXVY8n4amUbbGy40cC/a1aOxOOgecZIxY9OYPAJSh0pRI
 6nwfbbn7hyf+8EOI9/aGdW2biskq8xGCinn0Plev4zMaDENQRhZVYCHoqwGiv8hcEQ
 yAjCwUOu7kVSiUqgkq+EzJECsWOG2dHgc6gMLnCAotuz5twqcUXxxSrtov8pz0in0L
 o8IbJWbPa+D1A==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: yegorslists@googlemail.com
Cc: buildroot@buildroot.org
In-Reply-To: <20261117083825.2359598-1-yegorslists@googlemail.com>
References: <20261117083825.2359598-1-yegorslists@googlemail.com>
Date: Sat, 26 Dec 2026 16:45:54 +0100
Message-ID: <179829995432.3125045.14269940153646767544@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfIs43Qs5gQaQhPUzn5Q+oXqgNVvtA7WVABubTvHVIBu+dfPZhoDHBxWzCeBmzFwcrhIZAvuTgI/Yd3oiIQDiurD8Oupp99dbdxNwDjJ6lwX7ZGqQVO/j
 GYbMHCFYWUQKutDJ0h6RdCjCdaCZvlVblIz5MIa+KqJS9s1+I/o9JbIwqloyHMWAp00kCr9P2I7YegBaQpfwoytqukzfsOOE7X1dWeyStYIM0tt+DlW4IKBO
 VptzPuZnmJiWkDKdH8l6OCl3yEKIFF/yfWSr5UHltGk=
Subject: Re: [Buildroot] [PATCH] package/openntpd: bump to version 7.9p1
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
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Yegor,

> +OPENNTPD_VERSION = 7.9p1

I built 7.9p1 on x86-64 with static musl, both with and without
LibreSSL. The LibreSSL build set HAVE_LIBTLS and linked ntpd. I also
checked that 6.8p1 still needs the separate __progname fix, so I'd keep
that one available for backports.

Tested-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Thanks,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
