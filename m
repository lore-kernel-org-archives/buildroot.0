Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34AD8606A31A
	for <buildroot@archiver.kernel.org>; Wed, 23 Dec 2026 11:09:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=n9sG8NPs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=OLcRmeLQ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 01E4060B01;
	Wed, 23 Dec 2026 11:09:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FS65adyQw8yK; Wed, 23 Dec 2026 11:09:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 13D6360B0B
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798024186;
	b=ROLciiPLhD6aDANZ6Wh5DBArZ5bHveLz/bCywfVDvFGElWGIxW6ss6FnH7VyhgjCKlXg
	 rQXsRKrFYjygpciuFwgwHuI0dQV82a/rVMQAHNAe0qzpiz126X6BelBRnUijLv4k9BhdD
	 OYibIGrtH29lZ+k3GidjwXOdZU5F1ZiGKEEz6PT2j20cUUHhSDbOvD9cvbH5ilGS6qKIG
	 4FGSC4gxjJCLz9TFCUTc8w9S8kml1TYZmOeU0T13Wqu5O8QvCPSvNmZ+8UhvywGFJyGKC
	 GRkCV7ba6466v64drA0D8EJI27N31QFOcRKNVmRPaEOJZ4lYXe2N65l2QZ9cToqUdTQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798024186;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=Vj9VOvd4NRCCZJEqeqAI4z/7ZkbOscjIT/FX2dMsmVI=;
	b=qQrQi5XqukF9QWI+GL4Kubb3qoTlrfSV953crkAPFHUronsOPIDuyEn1WU1PXvsno2Fm
	 QxwB/kBRM/NvN3bSpeGmYe1t8RTwvkFiZfK3l0tfB6VLlEfV5xNCpSZwkPviXW9LurP/H
	 uA3diL+E/BTxoIYhmbWg2H5ZxbjNp87mwP5LOh9CVza3LsSByEwRjwh7/j4Y5C5wZjJ0O
	 uFaMrDgv7oL0oturdJ53OI39P8qY2Un9VI6nAy12PZZxYq3a/HpVZ8etLy2uPQBO4k4fc
	 tI6qSXlIv4P1+0hRpiaNMylGjbpeZ7eOVe+c8cCqdvFAs0HsnuYhJt4QkqrVw0PVQzQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798024186;
	bh=Vj9VOvd4NRCCZJEqeqAI4z/7ZkbOscjIT/FX2dMsmVI=;
	h=From:To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=n9sG8NPsIkxtJwx29Kmqa1DmImSzuVl/sVZfNPaskCTIJFU0bTqDpTmKbt92FkO+X
	 cMryhmRdziB2LbtVMRi8NYyft2A3IVuXINwiMLzXFHXn+s1Cuc0OnATUMQc1U9Q8eO
	 LUY/s3m3mxkcuYxLJnPX3FvDoSdGA+uewwQxu3tDtmHeC7c+OWxia1aIAquBg1RbFy
	 O8gHQM5useYChL0Ya0I8vbjCrfUeMju0iKtHokUBKu9VG/2yMopLxkKc2Qwqh4tmV/
	 CQw96oiLBzhOb7sreveg1vbWADg8aql0CLQlc7wq0qvKa1nmZvtTxblNGiw3ZLAWUh
	 30XrGnIBSWwDg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 13D6360B0B;
	Wed, 23 Dec 2026 11:09:46 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 6448B2A8
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:09:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5628740B45
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:09:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lj-KtE2GueVb for <buildroot@buildroot.org>;
 Wed, 23 Dec 2026 11:09:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B43BC40B2C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.156.132
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.156.132;
 helo=smtpcmd12132.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=OLcRmeLQ
Received: from smtpcmd12132.aruba.it (smtpcmd12132.aruba.it [62.149.156.132])
 by smtp4.osuosl.org (Postfix) with ESMTPS id B43BC40B2C
 for <buildroot@buildroot.org>; Wed, 23 Dec 2026 11:09:38 +0000 (UTC)
Received: from localhost.localdomain ([87.2.175.133])
 by Aruba SMTP with ESMTPSA
 id gKDwxTUKDV5J9gKDxxEZ4s; Wed, 23 Dec 2026 12:09:37 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798024177; bh=TIhTxvulW0hjuEqOGepj/8ZeoM+zVtiHedf0miyrh/o=;
 h=From:To:Subject:Date:Content-Type:MIME-Version;
 b=OLcRmeLQR1KEaor1yCzVcHMDj2CuRGCU51xZ89eoS1JDnzaKhxf+3dIFdDtDOIVA2
 9wVhJBYPZAj/7RNQz40v1CKPyIN1TGjfimFBZi9uGfa4LUfENnebM3nDIaRYdM1rRh
 xE+MfIjgp+NIu/Q+TuvMNkXYluAXL6flidhCOrS9wh2n2f8Os2JY5qwrBvifbwn2GJ
 gZfMJNasqx2S1ymQO+N0YqIai4u+TkTi0yZMm8mZ7J/UXGg0kkaRH349hzFlE9FMOb
 2ulckXOiglsAVeghkcJtqynmEf0prgI8glHfB/AM+4ToDVaYKbn7PCUG7e29pcqj7W
 jtM/ZZW+UI3Jg==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: buildroot@buildroot.org, Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Thomas Perale <thomas.perale@mind.be>,
 Ricardo Martincoski <ricardo.martincoski@datacom.com.br>
Date: Wed, 23 Dec 2026 12:09:36 +0100
Message-ID: <20261223110936.1743439-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260618065137.3987932-1-james.hilliard1@gmail.com>
References: <20260618065137.3987932-1-james.hilliard1@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CMAE-Envelope: MS4xfB2Ad5c8ZUiOTHmB+oktJ1d+MgEVXG3jXBWPG5x5HkQNXtS02uzI1CsfIKlwMA9BSpmBlJwHAA1CZwNQCuVHo0dl7UUGAAyOk1AMnqGkkrv2jRobRRMx
 N+XLOyqut1GwYjyUA2Uj1OxV6yfeSqlFgGgO8yc0Z92HPHYx1pFHbTmg3PLgFs5YGYDCzB2FIu2jMrNG6IkFLx5pj4ljbOwjpvhkNQmqcgFdTY5GijV7EjV0
 g8aMUpzyGjA2FyOR1iTidXl1SqlPWOnga2fE5CP5G1Md1vQbLRm0ae4Zcz7oR0eYHseRHOhd4iAsLvzxPERgvqOjUKvOV5Q8G3v6OGTDy/cP6vHfR5UPlyhd
 DjMZdxEdJ6I7avX0XeUb8Gijs6T1M+4wdw0acoe3MQyHwtb1viM=
Subject: Re: [Buildroot] [PATCH v3 1/3] support/download: add blake2b-256
 hash support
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
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi James,

> +        _hash="$( b2sum -l 256 "${_file}" |cut -d ' ' -f 1 )"

I ran python-async-timeout-source with the rest of the PyPI series.
check-hash accepted the 64-digit BLAKE2b-256 digest alongside the
existing MD5 and SHA-256 entries. The host dependency check also tests
the same length option used here.

Reviewed-by: Giulio Benetti <giulio.benetti@benettiengineering.com>

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
