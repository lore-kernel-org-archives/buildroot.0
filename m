Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93021606A321
	for <buildroot@archiver.kernel.org>; Sat, 26 Dec 2026 14:07:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=XHaCSz8N;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=aqJh5/rG
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6D0F080E44;
	Sat, 26 Dec 2026 14:07:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ntBQnDmQxf4Y; Sat, 26 Dec 2026 14:07:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 9D34E8096A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798294041;
	b=qq81CugfOW5XG0+ZxJE4YLLDVOyF8Q2Nz25MkYXQXafWuzTVgTPcIMQ8BzE9vYdUuPVE
	 uVJiZo62odwbDRSeAnXRMw1qI+jMKfLAzUPs9Ck51QxP66fQNFZqrqfNGEA3QuVB0MYBn
	 fkPxSKkdn907td8WGE7YNfSHk2aWdQ7HevUgBld8WxnpvpqWHAQZ3KHShzACN/9gnLD4C
	 jWJxSiMDKGnHrIn3QvGN8McmEtAsXYUUWVA+rnivcKNzv3OILOmqFSf+glcWQmClV/tki
	 RobKPhj2KgUQ4l+CHzpSwHGwXsWwx374JoYdW5aqU+GPcmOCY0Oh+9x8pcx5HjASWuQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798294041;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Date:Message-ID:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=4GG8U60KLfPDFJWzLx2VlU7cc+HdmDcED1Ixk/FkzU8=;
	b=YzMLxAWC/ZWbxMCmUAbIccUCiVjqjF06wWgjVC013pESBR+F3T2XbXIbbcrhu+F9N8Bm
	 CxpQ9rw9HGYgE7ATIl1ty4GYx/OtjbaSlu90mt+TDO6MaHoMb5htdz4ni+3/nrE+lYKrr
	 kly7OmvVIWhe9f1RNB/U7e+i3p1CZCI18GqCxMQ9T4czvnqwwxQTv/Jwbz9KNipTnbSbV
	 6NlNXvGTT8g9snm690Fc0vKYyJllo6ztPaz82PdJe7niBCqEQbZE4ZIFkhYofoL7GGPaO
	 5L+qvCkeVW7iHK6DWGYuoea9RskuKfVvjf72fYK0Ehzcy21CjiuymhaaqS05iP0D5XA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798294041;
	bh=4GG8U60KLfPDFJWzLx2VlU7cc+HdmDcED1Ixk/FkzU8=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XHaCSz8NIVzJu0y4OXCvOwuuK+FD1upOx+o/vro5SIA9SKK358MX43rrzzsIfymQi
	 ELGbqSOXmNJHJlBsjXLiS6bp9Lt+4tCdEXGvve2Q7AlYFn0AVt8ZtQIsWunq/Yv3nS
	 42jnwjk108Sk9g6OS47TlR7JYqQPoEhH+x3FDYIb1gF8ksmjqBHK2AECZdyU11TuGy
	 AWqoOWT0jSsgItSjRNskqdy8yUUgEbsLSir+srjNCc8feE+tSzU+AC9V6Nro6eENZ5
	 t0m7wQKV7NeuMzLnpF6K9w0ZvdgE9rL2iB7CO4tgPR1AysHEYijBs59BCeIVk5hhfx
	 Pd8mJflHPZIlg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9D34E8096A;
	Sat, 26 Dec 2026 14:07:21 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 71F921A6
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:07:20 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 63E8560607
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:07:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JnQQY5qp_sgE for <buildroot@buildroot.org>;
 Sat, 26 Dec 2026 14:07:20 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 9239760602
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.147
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.147;
 helo=smtpcmd13147.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=aqJh5/rG
Received: from smtpcmd13147.aruba.it (smtpcmd13147.aruba.it [62.149.156.147])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 9239760602
 for <buildroot@buildroot.org>; Sat, 26 Dec 2026 14:07:19 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id hSQYx7X9Gct6mhSQZxIJgp; Sat, 26 Dec 2026 15:07:19 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798294039; bh=LWp8NAWVoN+4OWUWCRDGwJZX2aWjthpx3XC/yProNBc=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=aqJh5/rGTtjpT99UWI8itopXND0t3I1psHxOEf3Okl4nl3QlQs4dmdaBDM4i8c7ew
 li1fbTpxogJwWs7jr/1WVpcp8quNkQAB3ja57m59v26Q8dGEZL4+/GPQWLhWCSlAZ2
 vcxIG1Qbyj2Z7gfUH/C24G4NBLimrYH/V8p6pyZkcgvOy3Ds6YgzriwvbOBvoglqS5
 j3MQvrupCcIrigXq1DPk5uYN4cW+QF12Jqz8gU9bvncLkJeaINuf1Ax/s+c4gFdZDf
 3EQPklar5NILr7ieb4MhNH2MFqNi1xS8D4+/9v8yIehE00OTWVQXfZr8IRm55efvp4
 lg02y+FcixQaw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: yegorslists@googlemail.com
Cc: buildroot@buildroot.org
In-Reply-To: <20261029110111.560829-1-yegorslists@googlemail.com>
References: <20261029110111.560829-1-yegorslists@googlemail.com>
Date: Sat, 26 Dec 2026 15:07:19 +0100
Message-ID: <179829403920.3112765.17848966045536720394@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfN9vDa8Phqh5ricHSAImGwWgL1S5q0j31uW9a0nppz/t/sLSWuzY4bKWle4fFkpxIAvZgiUOdhd66lbXGq8hgN1m92hJnLP3TmmvfFjQF8EFQ0AyhH84
 aCGtwqK/4mTak3PNp57e6uqCLaW2zryB1+B44VgfWG9RztyUDCekNxckhmNbpr8SIxwq6ikhGFUt3LkkFnlD3c2dbbiVqazechC7Zy4cQlmXLcB7AfkgEoUI
 1IgW2J70A7ZBhHQ/Ns1Qqyxs6EMnDwp0xlD6CoKNFkI=
Subject: Re: [Buildroot] [PATCH] package/madplay: remove package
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

Hi Yegor,

> +config BR2_PACKAGE_MADPLAY

I checked the migration with just madplay selected. Master includes it
in show-targets. With the removal, BR2_LEGACY is set and make stops
until I clear the old option. I also checked the madplay exceptions in
.checkpackageignore. The legacy entry needs to move under 2027.02 on
master. I haven't reproduced the musl failure.

Best regards,
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
