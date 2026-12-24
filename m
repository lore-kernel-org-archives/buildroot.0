Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C467606A324
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 14:04:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=QcqB+wkN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=TYQXiFUW
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id DC1E6606E5;
	Thu, 24 Dec 2026 14:04:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0bs8DN9TH8rN; Thu, 24 Dec 2026 14:04:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org EE561606EB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798121058;
	b=M60EB8ZCIRmlCdh6ZdL5CX+J7qi04T3kPSV9rBAnXiwrgdmJ7/9IlMirt9VeYXx/NBN5
	 rhHzZKxb2Xud/six8AR0XX3tTZ1WZ886cWluiiFRkevnFosVhVbwkEVt5WzpH4vwwlnZR
	 tD3PbyiFgosLVpInjon5XFWJpEhUR8FRQbG9MfRjmcYB4o/gWaALCCqPyqtwstTaY65wf
	 G35NAX3IvPfAcoUkk3/ddhqABS5Pmy+Kbe5TVw6nyf/xZziIjlRdtoxAzTN3UxL4M7dHg
	 0NUr+ZhQHVIx8v0jEGSIyL7nK/9lIP394WwtJICTR+pRDoXnIho22t+0g9qEmWE1PLg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798121058;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=dF/pFPlHFttP7JKzbjdpZTXQ0qWhs8IiNinNUVXZlWc=;
	b=QemBJ2JoJgPivT0nh7mQssNV2yVG2huLM8XYUP9mUW/AKz2choCRk7vgHeak0cC2a9Ml
	 f3i5GePCPk2lBYY0T1bJrte6meR7xricg5FaoZs+xZ7jUl32sCzYTIA9E0smtftBgsXRH
	 y2HLVrj3Dd63HB+0ufewtT3DrEtDQgGL8X9R3TWawpNpqIrP/DY3gjm828zQC9gFUPdJa
	 Iu6HbXJKwWmndWZ9Uf/q071yIDNiWx4n86cPk+/RTtYxrCYMaaZ5W7DW0lkb7T50ImiOF
	 8g4Bq0D1k6buBzj2581MOq08IKTpfvBL2yNAeKWYXMjFXvCJNwr2q/WmG+rv5CwFVQQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798121058;
	bh=dF/pFPlHFttP7JKzbjdpZTXQ0qWhs8IiNinNUVXZlWc=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=QcqB+wkNTo6RUB7m745VAY4B7bPumXA7D6839YeyE6SsI4A+K03QDglnZl4fQ13Jr
	 74UteaBboCrc1QrM/VsNZBr7hU7zS3f8Hrz9MHRpFUosnuVNxOcUNqMcyN+TCfY8pM
	 BtB1wdIkEuhTkR9GauqTJSuEvROr/Fg4xWbs804C5BxWIxZ+iN3wsTrVe321qbc3n4
	 DdL+eptiLmt60PrLK1pb1fr5W6he6vXHldm1YUzx44KbzQN5isEdq+3FS7bWWkA9z9
	 s1ncOfBN6JOQWaikhPFLEi6w2zesddVcz7Oeoj9P+SHYrk9RroFFMfrmdSGllCXSll
	 /Ez6dfQhAKECw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id EE561606EB;
	Thu, 24 Dec 2026 14:04:17 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1285A3A4
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id EBBE4405F8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5UlUMcOfcZuw for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 14:04:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org DD6D5403FB
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=62.149.156.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.57;
 helo=smtpcmd0757.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=TYQXiFUW
Received: from smtpcmd0757.aruba.it (smtpcmd0757.aruba.it [62.149.156.57])
 by smtp2.osuosl.org (Postfix) with ESMTPS id DD6D5403FB
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:14 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gjQSxOobdiOfWgjQSxA8Um; Thu, 24 Dec 2026 15:04:12 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798121052; bh=/4LVL2nfJR0g96UAuvAr6vbuEqj72Jep6NqxuEDEX7Y=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=TYQXiFUWTNbfWeFOjKQiCxqbsrx989NfVdg/+7+80iXZ+OnIk4CEUwh5690vUxpeC
 pYzZg5MpN+cEkctEX8NRJyE6L44Q1tbUYu0U7YL9qqRdKOeFAlGtcRWiTqPPabzZ8Q
 3cwmhoV1juhW2sw8CbpkXu/wcS5txPjUIcwuYNJWValqKSSG8cIiqtqch9V2gjxJAt
 3awasupodzmrazDiphOfJY4dPD2wQ+ploEnDdSuHEgCFxOx+6p93i2U5LpaNe+DLZH
 R/Oct9GyUpIblrARWnk9M17Tm9Oz+AbPczQxIGFyNhB9mLbiQ0OdruuoyRFxkk5rLO
 v3Um2aFF26PTA==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Scott Fan <fancp2007@gmail.com>
Cc: buildroot@buildroot.org
In-Reply-To: <20241030145910.2523465-2-fancp2007@gmail.com>
References: <20241030134339.2482614-1-fancp2007@gmail.com>
 <20241030145910.2523465-1-fancp2007@gmail.com>
 <20241030145910.2523465-2-fancp2007@gmail.com>
Message-ID: <179812105216.3799525.15879059186851122645@benettiengineering.com>
Date: Thu, 24 Dec 2026 15:04:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfGPS3zjKiQfumx2c/W/t0uvuuS4mNxlFkQZOrghbv7Pvo/tl2UVR5H4aQDGg4lO8wBbwh0OSiacD/+4rtQ+Azb2OPAnRo135njQt4xbUknE1+Zbx4cJQ
 KHRGV6xlQv8TIUf7wYkbOyzP5VjPo3Dp5XR/jfin7uBrAyjQYJ7JEpEKUcgPqHZr0cZG8WKUhTV++U70gb5X1YHTNOFCaRqv4FMahxzpE9Jq0DS2R3TjON1e
 fpTjkpTd4ZP41dohwO2WIFk/vVXZpJaqygwFgZRxyUg=
Subject: Re: [Buildroot] [PATCH v5 2/2] package/python-pgcopy: new package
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

Hi Scott,

> +	select BR2_PACKAGE_PYTHON_PSYCOPG2
> +	select BR2_PACKAGE_PYTHON_PYTZ

I reproduced an unmet dependency warning for psycopg2 with the Bootlin
SPARC uClibc configuration. Its current PostgreSQL dependencies need
three more lines in BR2_PACKAGE_PYTHON_PGCOPY.

    depends on !BR2_sparc # python-psycopg2
    depends on BR2_ENABLE_LOCALE # python-psycopg2
    depends on BR2_TOOLCHAIN_HAS_THREADS_NPTL # python-psycopg2

For the toolchain comment I used the following block.

    comment "python-pgcopy needs a toolchain w/ dynamic library, locale, NPTL, wchar"
        depends on BR2_USE_MMU
        depends on !BR2_sparc
        depends on BR2_STATIC_LIBS || !BR2_USE_WCHAR \
            || !BR2_ENABLE_LOCALE || !BR2_TOOLCHAIN_HAS_THREADS_NPTL

With these edits olddefconfig kept Python 3 enabled and dropped pgcopy
on SPARC without the warning. I also built and installed pgcopy 1.6.0 on
x86-64 glibc. These changes can be folded in when applying.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
