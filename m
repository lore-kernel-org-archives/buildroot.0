Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15A6E606A31A
	for <buildroot@archiver.kernel.org>; Wed,  2 Dec 2026 16:54:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Fdj2p4AE
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id D2AED60837;
	Wed,  2 Dec 2026 16:53:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id D_o8TejNy6wh; Wed,  2 Dec 2026 16:53:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 06AA26068A
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796230439;
	b=l/+th/LvxGQhlpKIjmvQ298UplKvmBAeinMbT/mv29Rm3882H46Jwkt10q3fkmLgUXAu
	 UX15hJvk/wE9qR4Ud7O97+F9Ti4pGEEKu2TzoBbchD6oYHvCNVK0uOgJEH1vdppE45Y7D
	 JCzfErwWIzZzmStdSgw0xsWgL2kM/63D60lAGcjr1FJ437kVr5O4obWfSLKjiNae1jI01
	 BZGQ+cqDCJstDs31yNbp527dIxM496JF/5untUosm4Hzwke9WftgwRH0ym8k0CLg4mYGb
	 sfn6C9gYQ1ODyMjLLK6JUb5cWvxlu9LvemUY2YrC1hf66Gj+rxq+7mobawfzlDa2EoA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796230439;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Content-Transfer-Encoding:Content-Type:
	 Errors-To:Sender;
	bh=dkU8HQz2Vwp4VWwTBr00dHxNcx3ji1OcR7yes9S7FTY=;
	b=m6d1cutqY5hwjsbd4rhAfZ2NtcEiEOYv5CA5H6ZHWeEeEfC92z9gb0wNBfUUwDLty7+/
	 iHxXjatufYRBoT17fLO05LrKER6LTBkYTAMn+uAKpAOm8U8jW1WCgKAXrPQs29R7QMyrh
	 WpsZhdWrTP9ov2JeaiTj0JDCLSxHDk6TFar7SwJrt2QHjaGtA1PSecbVkO6ugbsM+dOC3
	 rvKojc0E6RIrJ2B6YkfmhVCZrUI1DVFOf03RP1ra/k8y3jK+jBfrS96tskoU7eb4RU+sd
	 VAF4Eknv6wArsDGrbpgHZXGuY7HZTKZDV62aPVh42Wcr2nI0sA770K7A6A8T6c+uk8A==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1796230439;
	bh=dkU8HQz2Vwp4VWwTBr00dHxNcx3ji1OcR7yes9S7FTY=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:
	 From;
	b=Fdj2p4AEEHYM+Y+0CkmoBnASNtN+B/YE/qi3M8ADRusXkvcc4e3LH30KuoNGqYk+a
	 Q3/FHEdQUXmVQguGJiZp3DnWu7YYNsLOZxZC4qkO6SHBZSLjXoo+VDgArQqXiTTnw8
	 c2HTYMMCVOkSZsoGloBeIDD/jXWwoCnpZjkFRPv/Yugl9EHy29qjUIaJ8toq3YZKkr
	 Z19icuRr0ir4UDcKyfKUrEXhUxgvBYM0zEdWJOLZ2APc4wh21n6R2/pAJC/eJCzORS
	 HjPCVTNgNU9FkjSlvuuSrMMWq5gwjCSSPZU7ISly2EfIH+P6FUIMErCPaDhNqtaXDk
	 yi9AgXG2y26nA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 06AA26068A;
	Wed,  2 Dec 2026 16:53:59 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7E9D13C0
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 16:53:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 66BF1408FD
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 16:53:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id NmZ8geh3Euak for <buildroot@buildroot.org>;
 Wed,  2 Dec 2026 16:53:57 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org BB13A408EA
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=176.9.145.28;
 helo=smtp.bubu1.eu; envelope-from=buildroot@bubu1.eu; receiver=<UNKNOWN> 
Received: from smtp.bubu1.eu (smtp.bubu1.eu [176.9.145.28])
 by smtp4.osuosl.org (Postfix) with ESMTPS id BB13A408EA
 for <buildroot@buildroot.org>; Wed,  2 Dec 2026 16:53:55 +0000 (UTC)
Received: from [192.168.178.20] (unknown [212.37.174.96])
 (using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by smtp.bubu1.eu (Postfix) with ESMTPSA id D2A0E2C822CC;
 Wed, 02 Dec 2026 17:53:53 +0100 (CET)
Message-ID: <c1741093-b089-47d7-97a6-e057fc01a2c4@bubu1.eu>
Date: Wed, 2 Dec 2026 17:53:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: James Hilliard <james.hilliard1@gmail.com>, buildroot@buildroot.org
References: <20261201020116.1873731-39-james.hilliard1@gmail.com>
Content-Language: en-US
In-Reply-To: <20261201020116.1873731-39-james.hilliard1@gmail.com>
Subject: Re: [Buildroot] [PATCH] package/python-pysnmp: bump to version
 7.1.34
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Marcus Hoffmann via buildroot <buildroot@buildroot.org>
Reply-To: Marcus Hoffmann <buildroot@bubu1.eu>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-12.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 03:00, James Hilliard wrote:
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
Applied to next, thanks!
Marcus

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
