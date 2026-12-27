Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45600606A31A
	for <buildroot@archiver.kernel.org>; Sun, 27 Dec 2026 18:56:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SUEajku8
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 42964405E8;
	Sun, 27 Dec 2026 18:56:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EcL3x-0N8pc7; Sun, 27 Dec 2026 18:56:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org C3225405DD
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798397796;
	b=Ng5OQBli8rkpnbUTmlUZIQJuVtO5xpPlLrBHD3o/nqaiuIP2A21YYiPbWikWPzHXojMy
	 2tp6bksL+eSRukZcfAJgPDabQT5UjZvedQSjLAt5b94vPM4cpPbe+AnFRVSJdC2Rqto7S
	 e3MPnR6bhOcJD4eUmvXpaBT95b9h5aYka7WDgrHDJHJuWxB0dyNdY6FBMOC2GT+8ptshW
	 PTfAwfD7u/SlZinVORAPKSUUieHGQzpldLNsig/aoIR/a2xFeEBZ55TYmJM49mz8TbPqE
	 vdcrsm4W8ffd7gWXmhYYJ06Vo1pgvF8V8scbqf5fRmfhIjugRgO3DluS3z+fwzVewpQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798397796;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM2-Signature:Message-Instance:X-UI-Sender-Class:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:
	 Content-Language:Autocrypt:In-Reply-To:X-Provags-ID:UI-OutboundReport:
	 Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Transfer-Encoding:Content-Type:Errors-To:Sender;
	bh=JrTWwpD11g9wkmsHLwMxq3ecIWJHmOHyUUluhzlwCmY=;
	b=rasiHcC02FLDYeGHu8znYdlyxt1RrGjgQOlrDGVpvYvl8A/hilw/vaAXWBW2VjDs/LtQ
	 fuIuiJ1z+P7hnTZvJnv1QojFHBbC5vBKyczlJYgw99ExrACQVAEi2zzOf6EsPlzqnn3LZ
	 BtneVgNeeEzQtSdAIted92iPzGQl1loG4cIDL2vTLaIsRN7qGmo4sT6nkH61H7F31yEuP
	 MTle3yKV7HNnlrvrAloN/ngNdj8lWjTCgz5x4gsDFqfM1x2E++gRjUyW0bU3IhY90Ozs0
	 5DVAVShQ6j/ZhJ+hIW73dxEyKsSZHy4QsklbXRk1nlf8QVd5ZUFSg/XDqyAe4XPFoaQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798397796;
	bh=JrTWwpD11g9wkmsHLwMxq3ecIWJHmOHyUUluhzlwCmY=;
	h=Date:To:Cc:References:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=SUEajku8iUflOcVpuLMRHYH4j/F1CDmGAUMhPHQkZwqBK4OqkLSpAcEifF2N3IRRD
	 PZp4tMF/VJgLPVBRC9isgomHeqBz0uytQTc3rPcjmkZJiv3xkTwh3L46v+/d1PGE6b
	 zzhsz/ERtisZzGRC5GzREfSWTHIyARXevM4jlS4ZIFGE8/kmxWH/WJl+BDIGg2NRSx
	 kSoCz3+HLOBSwb6UWcHL1K7M/5szdoboPIVkwhAaLa0fgrGYSu74boJmMErzMCJ24f
	 8tEFVjQFwyIVic/TWiInWURw/Co1CUu8nKFv9VSeRYtT831XdpEPRvrtQ6/0xiFELq
	 pbV2B/DP14R5w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C3225405DD;
	Sun, 27 Dec 2026 18:56:36 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B32307AA
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 18:56:35 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id ACB1E405DD
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 18:56:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9SVfhN1XcBoE for <buildroot@buildroot.org>;
 Sun, 27 Dec 2026 18:56:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org DFB16405CC
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=212.227.17.22;
 helo=mout.gmx.net; envelope-from=fiona.klute@gmx.de; receiver=<UNKNOWN> 
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
 by smtp4.osuosl.org (Postfix) with ESMTPS id DFB16405CC
 for <buildroot@buildroot.org>; Sun, 27 Dec 2026 18:56:32 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1798397790; mf=PGZpb25hLmtsdXRlQGdteC5kZT4=;
 rt=PGJ1aWxkcm9vdEBidWlsZHJvb3Qub3JnPg==; d=gmx.de;
 s=s31663417:rsa-sha256:DUcqrxxex2NvStwBc6WISKH5Cf0b
 ai1O1nRX/12lqrMUPDjRKswA4Dh7V0jzEkbXvNRUsnbI1NB6UYOq04MPyAr4hUYuG43ZyEEMO9+
 06Mz7Nk1pXbc2RVXiHj85Lpf6n7pyXFfok2+k6fIrDq4Cu07IW0sjL9DZs2O300OMOKudzVxEYd
 fdQ9sGFQsSa7cKf2+cQDz4kgCs9VHym0PwBNxni7rCn8706kXttIAE0XXWgZnooeIyFs6Ft2lVm
 EhRMlq2iGe73VBGStnwFHfiJsJfqprrCh8gRLyqH3mF/x+11iA5bH5JOGEGxaiCyF/aYf9Ltyi3
 TGB8VWBfUkr0rg==;
Message-Instance: m=1; h=sha256: 5aRsfxZ7qnyXtoUbPZTKl7dPmF96nOnOYNMyZNUt5zk=:
 xPztNbYcNuD1xqmd2jMCOd35cNYWX/0sUHJr6yhc9n0=, sha512:
 /GvGO65qo1fysto2pmW5HZ/P1n6u6s4ag02c2lKurtlSuFo4XuMujicrWu78QSjeCuaSxs2jfQMtWOe5jW71Yg==:
 wlrDaPjlkgKRrKi8VVH5hWFkxypd0UAiYGIJWicqNq5ovpSwiOvIaRwpfOmXC2aE5QpO9vCzLZWl+7QZ+YvEsA==;
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MacOQ-1yJy3b0I5C-00llCP; Sun, 27
 Dec 2026 19:56:29 +0100
Message-ID: <9e7efc14-e9d5-4d89-ba2f-69b743c501b9@gmx.de>
Date: Sun, 27 Dec 2026 20:56:25 +0200
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Cc: buildroot@buildroot.org,
 Giulio Benetti <giulio.benetti@benettiengineering.com>,
 Romain Naour <romain.naour@gmail.com>
References: <20261215135247.1198535-1-fiona.klute@gmx.de>
 <20261215135247.1198535-3-fiona.klute@gmx.de> <azFXFgyRhXfWbeT1@windsurf>
Content-Language: en-US, de-DE-1901, de-DE
Autocrypt: addr=fiona.klute@gmx.de; keydata=
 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
In-Reply-To: <azFXFgyRhXfWbeT1@windsurf>
X-Provags-ID: V03:K1:L+Em2rHveTcMpF2suW6ek/6anguOwk5RnQ803h55Z6rlIPvRWDx
 yvGaeqAmjbg38Vq1/9zjh8sNOkvkGyAQ6HfQyiKGAmyi37hTGiU70bxvMVbiYqV8EYpsluS
 zv5sUVHfFSWVuXtxhrBlhD4i7ETsA+/yKMRUIpd4iVgaGLyP6eDKjPcqaNvAFePvsTTQ5Bd
 jAsYEasI5n4o5wV4aaAZw==
UI-OutboundReport: notjunk:1;M01:P0:E/RodfvADvM=;Vs+uN+R4dGn/rSsGo+7Qn8BBsZL
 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
 FRhPgh
Subject: Re: [Buildroot] [PATCH 2/3] Makefile: build SDK archive in a
 reproducible way
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Fiona Klute via buildroot <buildroot@buildroot.org>
Reply-To: Fiona Klute <fiona.klute@gmx.de>
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="us-ascii"; Format="flowed"
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am 27.12.26 um 20:22 schrieb Thomas Petazzoni:
> On Tue, Dec 15, 2026 at 02:52:46PM +0100, Fiona Klute via buildroot wrote:
>> The mk_tar_gz function in support/download/helpers already exists to
>> build reproducible source archives, reuse it for the SDK archive.
>> SOURCE_DATE_EPOCH is only set if the build is configured with
>> BR2_REPRODUCIBLE=y, use the current time otherwise.
>>
>> Signed-off-by: Fiona Klute <fiona.klute@gmx.de>
>> ---
>>   Makefile | 11 +++++++----
>>   1 file changed, 7 insertions(+), 4 deletions(-)
>> diff --git a/Makefile b/Makefile
>> index 4a45cd2a2b..c8cd90c7a9 100644
>> --- a/Makefile
>> +++ b/Makefile
>> @@ -627,10 +627,13 @@ sdk: prepare-sdk $(BR2_TAR_HOST_DEPENDENCY)
>>   	@$(call MESSAGE,"Generating SDK tarball")
>>   	$(if $(BR2_SDK_PREFIX),,$(error BR2_SDK_PREFIX can not be empty))
>>   	$(Q)mkdir -p $(BINARIES_DIR)
>> -	$(TAR) czf "$(BINARIES_DIR)/$(BR2_SDK_PREFIX).tar.gz" \
>> -		--owner=0 --group=0 --numeric-owner \
>> -		--transform='s#^$(patsubst /%,%,$(HOST_DIR))#$(BR2_SDK_PREFIX)#' \
>> -		-C / $(patsubst /%,%,$(HOST_DIR))
>> +	. $(TOPDIR)/support/download/helpers; \
> 
> I don't really have a good suggestion, but it feels a bit random to
> include support/download/helpers here in the middle. But OK, why not.
> 
>> +	cd $(BUILD_DIR); \
>> +	TAR="$(TAR)" \
>> +	mk_tar_gz $(HOST_DIR) \
>> +		"$(BR2_SDK_PREFIX)" \
>> +		@$(or $(SOURCE_DATE_EPOCH),$(shell date +%s)) \
> 
> Are you sure date +%s is the right incantation? My understanding is
> that date +%s returns a timestamp in number of seconds since Epoch,
> while mk_tar_gz expects an ISO8601 date (YYYY-MM-DDThh:mm:ssZZ).
Your understanding of "date +%s" is correct, but the documentation for 
mk_tar_gz is incorrect: mk_tar_gz feeds the value to "date -d" to format 
it for tar, so any format "date" understands for -d works. E.g. 
package/pkg-generic.mk already uses "@0" to set the Unix epoch.

Best regards,
Fiona

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
