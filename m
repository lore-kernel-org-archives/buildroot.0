Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36E5B606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 22:59:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=oZfASxwW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=KwuqO05w
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 14E6F810F7;
	Wed, 23 Dec 2026 22:59:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lcZaSlLIqqW7; Wed, 23 Dec 2026 22:59:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 49B89810DC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798066771;
	b=WJzxF38BKHHMPXNWStJx4EMCPgrQPsv4JigUiWAZrWzvgR4RZswgsBP+XA2TbOlu+ygU
	 7xCBwgUawa56S+/lZL6sT2R8JVwRkYP9iaYULfePkEYi8BapKolQAdeUecqmSREfPi0DJ
	 1JiIEDEap1L0i8geXvSbM+2Adp5Xe4JWzDOkVf1StY0BR6o76bfuvlhpzCa/b4CAApf4V
	 srksfTbzc3a8cCsEmkZiGx5jLYbyNfiRxlKGO2IRZ6Y6jzS27U27VPzsOVhmbNj8LaLny
	 GjACl+u8Z9wUDeuQh1Bv19K6rfcZ/X6/M1/yMHXUAb/4ICe9aiWe9kk0GPj/Vwb32tQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798066771;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=fAt4J9K37V2Mt+bP0bii5AIJhIz7N+4O5/4L1o9MGJA=;
	b=tVK+E2jyMAiTt+q09rOq3bm41dL6NzVfHaDHLrchsQq5uMR/5oCPnyXlRosjoxsqNvZg
	 aZGDubrnJZ56YTPwHtwXSvGOKSKfr3WNoXxZzDEOx34Xw5kB80EWP34YQ+y0ufD3sN+oi
	 mHAXWTf8+ZzuGP0OhRe5Hr1tycCQnY+2BmpOOnXx4vKiPNxp9PWFykaZb/0KRPtu0uQYx
	 CLnC8RuqRxD69xYz1XkZRWkapxhp4vXGlIJ3L0lcuiANelc2ALCQT8W7ckr17PJxBD20/
	 dkzGzzVNu9Cjvb/iNWIqUZKGLDnpcnZ3LacVUkb8qZvk/0i4h7478OElHDeQVqbGOow==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=KwuqO05w;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798066771;
	bh=fAt4J9K37V2Mt+bP0bii5AIJhIz7N+4O5/4L1o9MGJA=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oZfASxwWJdB/BOubYvn5VCJtFV67y3BCNifF+8i7lRXgmJ2ryhRx6w3HIBi58DplY
	 T433YYB7s6A2n0fnyLgLDKGdWAkkxBhr+x9+UzAAOZTRJpKKIYl530jfR+7NOoru8f
	 /6DL8D4uKh8ByCzkxIpNCu+aU1qGUA0HOZF4ZVswJ84RmYUHV18BsNVoacwM5Rgic5
	 6DBO2KB5DtlIcSVFhyDP2nyzj3SuigiPmpWCG63+lFLn2xaw11rXmb/fw5ZylHjvAg
	 U7rQMfFCpqUYW1EA8uk/EyzMYdA0q79UApVNdmMmi4Keyzm08h97jYw01ZQQkLSp3C
	 98zHmdNTcJTaw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 49B89810DC;
	Wed, 23 Dec 2026 22:59:31 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 98EED6C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 8A677810DC
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ev79WcEXUEw2 for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 22:59:28 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9ACBC80E0F
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.161
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.161;
 helo=smtpcmd14161.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=KwuqO05w
Received: from smtpcmd14161.aruba.it (smtpcmd14161.aruba.it [62.149.156.161])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 9ACBC80E0F
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 22:59:27 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gVIsxSi6gFSE1gVItxPwpi; Wed, 23 Dec 2026 23:59:27 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798066767; bh=oSAAB0tPGo8TZ6v6MNe/MKzSxNdHVS2n0zZ6nroPQ4k=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=KwuqO05wWmPg7zHt9VS/c2OhhOToE15ZKgSWmHQaXVY+nvm0qIxk6msNeb3XzP2cI
 URyOVuSEknyQoKwSWvpiC8OoBNQBGIdCHbkmmQka5vAp7ivQMZpQI7DMvuIPZgfrw3
 1J3tQEfRaDeyy8NDAv5GzZuPhHOxJTDSXWzv2gL0JwV0bNRsmEDvvTzSN6zYPu0Wo1
 FHcS0ut+hvA7Q9Zc12DZna6/pe9yTeG3SF0B1d1PZhKRMvLOS+em7ywMi2mLOpBfxE
 BjYxJ9xnWvO7dk9DWItYjCe1jk9gtRtOaP4lb6+64nAiRuFQYiOXS1xO5SL6BCUjER
 LL3x9enwpBShA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Kory Maincent <kory.maincent@bootlin.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20250528-fix_license_toolchain-v1-5-34295630709b@bootlin.com>
References: <20250528-fix_license_toolchain-v1-0-34295630709b@bootlin.com>
 <20250528-fix_license_toolchain-v1-5-34295630709b@bootlin.com>
Message-ID: <179806676722.962175.17247037703401855568@benettiengineering.com>
Date: Wed, 23 Dec 2026 23:59:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfMpPuKuGKYcT9fDK5Iiwtk/535PtU9b2JqY5j5WgpqTHnSDGyxC2sTylHQBHswQuHSFxWwBfs6aVN4nb1cFuekneYAWflmxBVV3s/hajWRIq/Va4mW38
 Gzpsx65EQ+ZZF8V7ScjeDcrP2eFFqHsh3hGPyaE4mNGSewtF5+4aQhz6PP6U2iioqqAdOEcyDUFaa88EPHexpeojfBDnAvMwfbO5qsU9zmv7ZuTsCRqP2vy7
 2jGEEkwW3wA9ioLo+04a3Dmgh2mpCjJ6DROsGVzzDsY=
Subject: Re: [Buildroot] [PATCH 5/5] toolchain-external-codesourcery-mips:
 Add support for license file description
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
X-Spam-Status: No, score=-4.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kory,

> +TOOLCHAIN_EXTERNAL_CODESOURCERY_MIPS_LICENSE_FILES = share/doc/mips-mips-linux-gnu/LICENSE.txt

Master removed this toolchain in 4daac8b973, so I would drop 5/5 from
the master series. The package is still present on 2025.02.x. I applied
1/5 and 5/5 there and toolchain-external-codesourcery-mips-legal-info
passed, including the LICENSE.txt hash. If the LTS maintainers want the
change, please target that branch separately and include the
prerequisite.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
