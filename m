Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF5B1606A31F
	for <buildroot@archiver.kernel.org>; Tue, 29 Dec 2026 11:08:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=Vk46NzI6
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A5D6280C97;
	Tue, 29 Dec 2026 11:08:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ljeMbRaHNzoY; Tue, 29 Dec 2026 11:08:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 6A4AA807D8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798542498;
	b=b7GKZsv0g1AYZbCzJGTSFRCETd+H1M+q3pNxOtceDY9vkNUGjN8ng7EtiXsTVeug50kw
	 kH6Zw/EPMZm5A47YhXXJ30+xKEBZtoDRt9+bdnAqCRK2K1q8Ha37ZKYwnKM/7MI/wphLF
	 8v+endd1rXrwQuAoqrXht3ua0buPqFxPTA8Km32BL2XVrC6tULE4WR6YO07ppe2kvwxno
	 OZRpSiQOkeEDKe7XFJo5Ylo09i2dFfl+iDvKc1Y8uPV9fQXoXSpKGRQcURp0We9aKUfaa
	 CtPx13efBl/dzsn9M0hil7ylZmkeTMqGgCLCC3hqqCell39HVJiYE2aKK90bkwnvvXQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798542498;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:In-Reply-To:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:From:Reply-To:Cc:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=9ZF3Fld+yMBdPCJVZZ4zbDQwD+W4BeSfu/MIvb+xsRs=;
	b=n/dibZVoMAy5PiQDFKGm1AbnmBNtUeM4/zkYxY8ork5qmAIycJaqAgzSS5aDHnZMBCI4
	 S96E3gY10zhjeemegdaI1gu8iPB432PXNZ9cvgqmCpRSvPh6nUVOrWBreGkm1UxP3jd2+
	 e41F+Ui3qTt9zew+JcvjTs6cd10IUyPRz2iChlAofUqmU6IH91WjOt+cHRelxjVHQJsNb
	 KeR/pBgRP9IYBLNa5/vS5tDjy6xHcvIGlO0DHWmHOe2iLIK2ucvCuStYOdK64sggRCgfL
	 OJuFnaDesBMzEnBBW6mXJPrlOD9ZDt1QUiSLt2O+VJWVOvFhrn+QivX9Xy5VRiMPZXg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798542498;
	bh=9ZF3Fld+yMBdPCJVZZ4zbDQwD+W4BeSfu/MIvb+xsRs=;
	h=Date:To:References:In-Reply-To:Subject:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:From:Reply-To:Cc:
	 From;
	b=Vk46NzI6vV2Tcdw9FM23rD+09ibrrdz33VbKdOX3YCvjctI2N8IOHovxOrJkdgjzK
	 v0z8AAnSoNiNR/tqUEenTt69+crKQiCLWQKmP1O45aSt0ldeJv82zPJXHSR4uSz6HD
	 kMhGYfkYigqcViO/BPI6rcNyf0+Af6hK0ivock4T+0+NZNrjtJ8ku2GJFQDgQNuL5d
	 14Oo9x/GBfsHJm5A65CO6w6XrD5bhxCHmMET2Oowf2XnQZzCo+x505XdHXlPRE9Zvd
	 gCs79bLZkyPJJLof2JyDDM1KEV6NXe1I+wwVUyDhj9m/doC539kDcFdK8WY21uTcvc
	 CyYgchhXmuneQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6A4AA807D8;
	Tue, 29 Dec 2026 11:08:18 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id A3F63A0F
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 11:08:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 89C6D402BC
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 11:08:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q41BTtJ5ALAw for <buildroot@buildroot.org>;
 Tue, 29 Dec 2026 11:08:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org D6C96402D9
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=ehristev@kernel.org;
 receiver=<UNKNOWN> 
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D6C96402D9
 for <buildroot@buildroot.org>; Tue, 29 Dec 2026 11:08:16 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id D23A660E5B;
 Tue, 29 Dec 2026 11:08:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 520831F000D9;
 Tue, 29 Dec 2026 11:08:12 +0000 (UTC)
Message-ID: <1ed7390c-9d6c-4d3f-ae90-e84dbbbb709e@kernel.org>
Date: Tue, 29 Dec 2026 13:08:06 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: buildroot@buildroot.org, buildroot@bubu1.eu,
 angelo.compagnucci@gmail.com, thomas.petazzoni@bootlin.com
References: <20261103-b4-wpa-supp-driver-v1-1-3a9ba4cfc5ea@kernel.org>
 <23a1fd3c-f176-46e3-a6f7-1e10ccffaa41@kernel.org>
Content-Language: en-US
In-Reply-To: <23a1fd3c-f176-46e3-a6f7-1e10ccffaa41@kernel.org>
Subject: Re: [Buildroot] [PATCH] package/wpa_supplicant: add wpa-driver
 support in ifupdown.sh
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Eugen Hristev via buildroot <buildroot@buildroot.org>
Reply-To: Eugen Hristev <ehristev@kernel.org>
Cc: Sergey Matyukevich <geomatsi@gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/17/26 17:54, Eugen Hristev wrote:
> On 11/3/26 22:14, Eugen Hristev wrote:
>> For configuration files like :
>>
>> auto intf
>> 	wpa-conf /etc/wpa_supplicant.conf
>> 	wpa-driver macsec_linux
>>
>> the -D option that selects the wpa_supplicant driver is ignored
>> by the ifupdown script.
>>
>> Implement the possibility to have the wpa_supplicant driver selected
>> by the script.
>>
>> `wpa-driver` is documented in README.Debian, which is the original
>> source for the ifupdown.sh in Buildroot :
>> [ eed183e67e02 ("package/wpa_supplicant: adding ifupdown support") ]
>>
>> Snippet from the README:
>>
>> Choosing driver backend
>> =======================
>>
>> Set the driver type in the interfaces(5) stanza for your device with the
>> 'wpa-driver' option. For example:
>>
>> iface eth0 inet dhcp
>>         wpa-driver wext
>>         . . . . . more options
>>
>> If no wpa-driver configuration is supplied, the wext backend is used.
>>
>> Assisted-by: Github Copilot
>> Signed-off-by: Eugen Hristev <ehristev@kernel.org>
>> ---
>>  package/wpa_supplicant/ifupdown.sh | 4 ++++
>>  1 file changed, 4 insertions(+)
>>
>> diff --git a/package/wpa_supplicant/ifupdown.sh b/package/wpa_supplicant/ifupdown.sh
>> index 569344b683d7..21b29188bc70 100755
>> --- a/package/wpa_supplicant/ifupdown.sh
>> +++ b/package/wpa_supplicant/ifupdown.sh
>> @@ -24,6 +24,10 @@ do_start () {
>>  		exit 1
>>  	fi
>>  	WPA_SUP_CONF="-c $IF_WPA_CONF"
>> +
>> +	if [ -n "$IF_WPA_DRIVER" ]; then
>> +		WPA_SUP_CONF="$WPA_SUP_CONF -D $IF_WPA_DRIVER"
>> +	fi
>>  }
>>  
>>  case "$MODE" in
>>
>> ---
>> base-commit: f03de2f6565bee2d53442d1a5358ec0fc400cf38
>> change-id: 20261103-b4-wpa-supp-driver-91103fad8ca6
>>
>> Best regards,
>> --  
>> Eugen Hristev <ehristev@kernel.org>
>>
> 
> 
> Hi,
> 
> Anything missing for this to be merged ?
> 
> Thanks

Maybe I missed to CC the proper maintainers, sorry.

Eugen

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
