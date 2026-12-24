Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7D79606A31A
	for <buildroot@archiver.kernel.org>; Thu, 24 Dec 2026 14:04:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=By1K+mcD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=XcyU3rUn
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id A1DC1606E5;
	Thu, 24 Dec 2026 14:04:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id id_iwMvIXQKl; Thu, 24 Dec 2026 14:04:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org D178860714
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798121081;
	b=VL6t7cNxTWUuuCNzNajKZd8IS84opKtS8xqZidtoPxOUJ8Ly30Kuv8YWQf/t8Yn5b5Nq
	 AH2fImDQtz1ErzfRDjhjMlMFpaL+KgLP4aDZXYli6g7Vz3TVUcYBm5ngVKBbMnnO06l+N
	 +3hC+eik+iXMi+rOj36lqFRNCyGLLBY2HfdMn5GOJKVW/3AvE8sFOdlppB20tRbkeSYPy
	 dAbpyrobiwuy9ep7HJk9QcrEZ9Bnr8IPszPEcQJkNu92eTnJLBrrcpbuGgWRWiBs1emo6
	 BZ5MYWtkLokmsG5PIH8JYATeElOWNf/FJ7R040mecMJhCmCEsNW218pLKGNVQ1SJxJQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798121081;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=JsB2zuoLljQSBOdp67he7AhPVrrNPk6GNtAElkmi4xs=;
	b=dj7Gx2zeYYReHOkft9jWJUV2ZUAKp36znTDdd0q3IAkipMsHqM0DUIpPhiCSMlrffEPe
	 ZrRpQmiF/cNN6LCm+6BYgVPJp7ZUK2cahUs6Grw9Ceu9yoHPR47lA7IDJkmAZrMZEEGq3
	 OcyglT0BRWWbfZMBUckyuJZB9QsA6csqb5iqaBpPxCvzONrzrbCpe2e/UIAFmZ3Os4Nrp
	 2YET8ir3ckIXXdUHbo5wfDUr2aqS3e4a8WRcddB+M+8Zyl4xXpSHPt/2Xxzp0NpQnPOBj
	 hZnbAKwL16E6RlBNtflrYNnop85oI/Sztyqhef+u5pDhDfrz43b+Gf77AXXvdgdqLKQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798121080;
	bh=JsB2zuoLljQSBOdp67he7AhPVrrNPk6GNtAElkmi4xs=;
	h=From:To:Cc:In-Reply-To:References:Date:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=By1K+mcDtDpQaNftlcGHC+FbUd9evFaN1eNuttWQqF9F7Qb25bAkSF90mjNbCLAUs
	 zaLKZglhEPO6DLVDpv5LPAYm+rM5zVlGkLA0z+nIqK3eCeoTYWSVTNLigNtQqe/FhJ
	 NpFztOZchcuACWMCpLqz1MgOeHK4SgkMxmovvwWo650oyBeRLnd34YvetF4pfqaaLM
	 weBXJj1ml9u8AYlM8bZF7t5IffksCGkJSc18vFrP0SerqOiq+q5O0TkQbIF7K7SNRG
	 og9SuQEhGfva0eWpcODiUJf++qwrWrA63m0x6JNHn0S3mfPSBe+y0uTPh2O8/nEc8+
	 CBEGcKrv9iA6A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id D178860714;
	Thu, 24 Dec 2026 14:04:40 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 755B63A4
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5B86940604
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LZSwdJcUpq1B for <buildroot@buildroot.org>;
 Thu, 24 Dec 2026 14:04:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 71DE3405F8
Authentication-Results: smtp2.osuosl.org; arc=none smtp.remote-ip=62.149.156.57
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.57;
 helo=smtpcmd0757.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=aruba.it header.i=@aruba.it
 header.a=rsa-sha256 header.s=a1 header.b=XcyU3rUn
Received: from smtpcmd0757.aruba.it (smtpcmd0757.aruba.it [62.149.156.57])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 71DE3405F8
 for <buildroot@buildroot.org>; Thu, 24 Dec 2026 14:04:35 +0000 (UTC)
Received: from beng-casa.benettiengineering.com ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gjQnxOoxciOfWgjQpxA8gO; Thu, 24 Dec 2026 15:04:35 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798121075; bh=1+VSYgWmxk6gyvuEPuPewkVj6aQkjWqDX2RoPBhpnKg=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=XcyU3rUnY45+fLPJid6UkRVI49A3r3+D9RM+qLNM2fSqrQSJ6HvKWqtrjlv6aqxbB
 J/MkJHovliagMwmqcAhXTPKlB7wQrFr9QXTDd9DldwCgNuQfeCel3p4frDgkO1nsYX
 Fqoe+O2j/kfNkRWbtcPXn8G57ISQYXvtoKYMv1jmeZiAD0ABtepqSrCvc3Vm9XL0K7
 TYDIb1ssGn7IBBoqOmzoMeXi/yW2BRTZnks7ZjpG0V3nCxhrqVAnAq/QbS1A+in1/M
 YyvUvKI4zqaw+KkBWAFMXv9veKsiMsmiEhmPmxvAs5/DJiFbJlfOc7nQJB6o6ZAsas
 zRYc8OtlE+HPw==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: Bernd Kuhls <bernd@kuhls.net>
Cc: buildroot@buildroot.org
In-Reply-To: <20261023182805.474759-2-bernd@kuhls.net>
References: <20261023182805.474759-1-bernd@kuhls.net>
 <20261023182805.474759-2-bernd@kuhls.net>
Message-ID: <179812107503.3799525.8399779390515638478@benettiengineering.com>
Date: Thu, 24 Dec 2026 15:04:35 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfJk8q9HCSnVJ5MSYkn+vZ53mrgUTLDqwkEgjufuqA1zEdkLIchDs94qKgZGXtfVZSuXXN//xeKWtC/h42l/OkqNMi0sWxAqeox6cc3BZl8UnvYVLjTy4
 v9QqmavmVXelEcii1I9wBQ4DnxkUgX4bX6QgoXFtrNIu8GK1fcyo0ZeB8i+ygqXZksws0r5dKk7eQ2NpPAJT+EjD76bJffad/nTmEkAFRD5bdRI76cwniMzz
 6GvkUC5EY0RBkFEKy8+9C58BpZUCRjwY6QobiPyR2oc=
Subject: Re: [Buildroot] [PATCH 2/2] package/exiv2: needs gcc >= 8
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
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Bernd,

> first released in version 0.28.0 which was added to buildroot with
> commit 5e99e8a38282dbd810450c4be0156ea77e4c6e04.

I checked 5e99e8a38282. Buildroot went from 0.27.6 directly to 0.28.7. I
would fold this wording and trailer into the commit when applying.

    Buildroot picked up the std::string_view requirement when exiv2
    was updated from 0.27.6 to 0.28.7.

Fixes: 5e99e8a38282 ("package/exiv2: security bump version to 0.28.7")

> +	depends on BR2_TOOLCHAIN_GCC_AT_LEAST_8 # string_view

I ran olddefconfig with your GCC 6 fragment. The option was dropped and
the updated toolchain comment appeared. A current x86-64 glibc
configuration kept Exiv2 enabled. Kodi already requires GCC 9. I did not
test the exact GCC 7/8 boundary.

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
