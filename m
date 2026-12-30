Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECE7F606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 16:16:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=WFj6e3qq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=PWuJhoGT
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id BD13B6064C;
	Wed, 30 Dec 2026 16:16:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qXOWCHCspFC2; Wed, 30 Dec 2026 16:16:35 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 3B86A606BD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798647395;
	b=UmL//Pd8WEQS65hWm+RwL78fFnTF+4jlhPTD1RR+aIpOIPrlnRONMReTipxIY0s0YMdH
	 2nxrRk2ZUObYZ5CTae6tx2RkVFt6OwMPm8mgxG7Pz0LFAz6QNGNB+NNY/mEosCABxmiIH
	 xtVR4swtUDd+QCQhuJdDFZCkmGwzj92FfRUJYCppjU7xT8HEdh5XD+pejAriEaagvruCU
	 IWTcywHkii2fI0U17IrJ0UspyiyXBhhP9EWmfDeti8szBNS7NYYC4/FLgsoD5/V5+XaMV
	 Kec5ozAyJRGGhtV/tiGYuPf3QHSlzgYDICiR19DYJiprp6hcTZJ7xitq/2tw7ypRnuw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798647395;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:To:Cc:
	 References:Content-Language:From:In-Reply-To:X-CMAE-Envelope:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:
	 Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=qybvAZpVuKniI7j5yG4Nv0jF6KE2vX6+3yriFKOBfPg=;
	b=oqkdixmypriSNI+l8FbSzIYJATRfWoOdAzm8+/IfQG+jwZ+/Uo1ITqtiXNIOi/Ay9Gtr
	 mQDfOCsgD3Ca34IKD2W5GlQ8rFiUzDf+Y2zfMohnvPWN32bcFM5S0+ZTH/F3X7q85byUO
	 6y0GYp4dFphrMmvxhKtddsTfVDadwuisHyWCB0dkpjJMPX+QRXmddvvmBBfvjUQGb+12L
	 E0b1+t8gP+yVRvH6utVVsT8a01/9qczpGp0R544sGZqqxOoY8Zr9lEkshquuTXL3B/1wx
	 A74BXOkBvOIXR8VdoswCiS6xix6K1U8M+JLT10rk9ahLwz1Sy1BrNOKSSxPWN9wn9gA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798647395;
	bh=qybvAZpVuKniI7j5yG4Nv0jF6KE2vX6+3yriFKOBfPg=;
	h=Date:To:Cc:References:From:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=WFj6e3qq4SzZvYF+Czx/LSMwbT3aUgE/7rBUDkBHg6hgae/jAGM23UIjbsVP97ELv
	 ZjVIPsaj9bzk8qUzSomuswgd1WFoHrT8ZJcVPSpCOAWM2MwW0VGOxNrcsFS0Qbca5t
	 TSgHvCO33jafeaHY0RJYEoTGjmsFL6ravvbWCVJK4HlwIhV4psKoF/AQZJKmFrOwnA
	 TLc2gjnh3BQEx6if8St3HcSFqryySZNCfXoIsPo3dDHkTEh98GGR/9Hs2CMlpHqTU3
	 xemEeacEnQHAvv4il9yfWEZ9TKshH0WUaLlug9vPX39bKCqcruCRpOThJNljkkHsp/
	 jTR8jvipMdVtg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3B86A606BD;
	Wed, 30 Dec 2026 16:16:35 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id AD0CB1A6
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 16:16:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 922804008C
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 16:16:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ry9l8Ka1Uo8k for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 16:16:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org CE02C40079
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.146
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.146;
 helo=smtpweb146.aruba.it; envelope-from=giulio.benetti@benettiengineering.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=PWuJhoGT
Received: from smtpweb146.aruba.it (smtpweb146.aruba.it [62.149.158.146])
 by smtp2.osuosl.org (Postfix) with ESMTPS id CE02C40079
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 16:16:30 +0000 (UTC)
Received: from [192.168.1.4] ([87.2.175.133]) by Aruba SMTP with ESMTPSA
 id iwLjxqQ26hnl0iwLkxJO1r; Wed, 30 Dec 2026 17:16:28 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1798647388; bh=Sh9RhvKQ2vG/lsUDELqJXi8d77Pr/m30ckgDSFfAS/Q=;
 h=Date:MIME-Version:Subject:To:From:Content-Type;
 b=PWuJhoGTJoeEMtBXLgMfbYiWjx1cEY2/XXYXUdJV9duoR9PCepc5kMK20cKXJomIf
 tey9eD4Y019NITb5+2sIsqbL00HDe12D6Uixnyuf9YUCSBoAk0AmOFvwIJhXUoFKm6
 avTbJpFP+InJyK4q7IGR3ERG2smfhQOzkGtDFVZmAQuF4tVRrEUskDu4PTjOO9Qqkp
 86POoQjnx0mr0/KpV/su3VMUgO/gZNyahhMdVdF5tHzYBfH4Fc1z2XQ6Wey98kDtbu
 48PqI2hg0NPMXig8nAuhWtebLGkpIet+lFUfEFTNAC9UNv6a5ygFvsrr4A6nudwVV8
 bCjHSUzsJwcOA==
Message-ID: <861b6d61-82d2-4630-9e62-7f3529ae1154@benettiengineering.com>
Date: Wed, 30 Dec 2026 17:16:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: francois.perrad@gadz.org, buildroot@buildroot.org
References: <20260612082022.268330-1-francois.perrad@gadz.org>
 <179801602318.3730859.16652624675511872565@benettiengineering.com>
 <ayw-hox5eD80h7vw@windsurf>
Content-Language: en-US
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
In-Reply-To: <ayw-hox5eD80h7vw@windsurf>
X-CMAE-Envelope: MS4xfKcv4xVVDe6zZEz2qJk4Zb5lyBKctmPKuiIVdZckU6eVWiew24fsMPYzYbM4mCspxnZlA6My+kxvgMglN9o2t0Rjl9K+fhwQx7MGv8++8jxDHRrSZrDZ
 p1v6qkEfgyzfGHIAGmutSs3X09Iw/plf0bE/YA9fBNX8CfNKBARUmMCOKIzVJseZNJ8HuBMSWoE6bSA0WKvVxUqnkPq9D/EQPU8C/JHRukZlkqOoXWXaiEhC
 j9GhSzJN90eR2CGLrFNRwpKgHbN2UpwBskCXwx1sZQP1lv8QxXdIYs+UC2Vl+L2n
Subject: Re: [Buildroot] [PATCH] package/lsb-release-minimal: new package
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/23/26 22:35, Thomas Petazzoni wrote:
> On Wed, Dec 23, 2026 at 09:56:39AM +0100, Giulio Benetti wrote:
> 
>>> +LSB_RELEASE_MINIMAL_SOURCE = v$(LSB_RELEASE_MINIMAL_VERSION).tar.gz
>>
>> Could you also use a package-specific archive name to avoid a generic
>> v12.1.tar.gz on a shared source mirror?
> 
> Unfortunately, I don't think it's possible. The URL is
> https://codeberg.org/gioele/lsb-release-minimal/archive/v12.1.tar.gz
> so there's not much that can be done about the filename.
I see, thank you Thomas!

Best regards
Giulio
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
