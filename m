Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A2A606A31A
	for <buildroot@archiver.kernel.org>; Tue, 22 Dec 2026 09:55:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=HRDiNKIQ;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=m3jclCqg
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7FE1B406AB;
	Tue, 22 Dec 2026 09:55:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id lXWIFLo23l_v; Tue, 22 Dec 2026 09:55:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AA7484068B
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797933317;
	b=fjfP07M3aFyKpQ/ybtPdiJ9oZJFNGJtzZPMKqBMWrC1i6+UpzVA3/4yTwwRiaEq/G/oH
	 lBwz4yTjCGGt8WdP+74GY4TJumi2vSk7lb11aRiYkIy3mL/nF009nBvpNpMkhkk4aLXbN
	 a+9U/emV45eaDEtVJtReBtus12KKwrtbq5WIeR+d6c6aNPfy2OSWrhoq33YWrKCA8rh4b
	 JwQM5pr2TmSoa9eoiSvV3wpeueJqhUFub/RIW6E5OIaF434KMqbBs9tefRLScPE+F5l6A
	 Y4/xesBANEs/rWP0g3/oPOzFf98SglEAWY2tae9J0/RLJjXfpM5ppwSRIBwl9SmzQPw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797933317;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:To:References:
	 Content-Language:From:In-Reply-To:X-CMAE-Envelope:Subject:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Content-Transfer-Encoding:
	 Content-Type:Errors-To:Sender;
	bh=yptjtZK/7oMgIeKG5GNTjptZaHoG4kwc/4Y5chBJpdE=;
	b=Rxh/pWK/zu+kbn23LwFW2K10cbkso8RggZM/xi8YW7G9FF6HGv6D2zQZSw3JenvbT57C
	 eIoC0XaHKuZ1p5F/fCnk2ogitQu42rN9EEBMu4uc8WPKDI/HRt1+uUqvjsBCnG2a+mHUR
	 Ar6p3BPzwFws72yuY1/AfbcoJ+qjI/TArzCueB8z9VqkxfXVgL12oRjgzcHRFouvmP93V
	 GrI8I+e4KpoUWO9LpD4bzp/zOOYrQzBwfSU6cTmCsps4RO9IslqsTjLG0YpAW9tE4BHOX
	 bLsO1zZxUeTuGzCMtXIldJszw0JH8fLTizTAQtPsBPZRw8/70AlEza1X51mzW+XOA2Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=m3jclCqg;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797933317;
	bh=yptjtZK/7oMgIeKG5GNTjptZaHoG4kwc/4Y5chBJpdE=;
	h=Date:To:References:From:In-Reply-To:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HRDiNKIQVxEIxPjKjPpdLQ/z5PCYrQj09GJkqiV3B+weBnbwQkVN694btbigqbrDE
	 PIAds5idQL4/7ob0IlZv0ju9S3I4BQLhHeTAqLNIQmPNGCOvOropTHoNBrs+FiRtr0
	 7WNE3PniI8BHe97i64qQqwuhenY8eWF/o1da+xhnM4Cjb4vKFZJX+kqlEwpgt5fGLw
	 oaIirhMsuoj0Ay0B3yb6LyujeUeD+1FtvrP2PfKb66vSRfm976Cv2HGAsqmdkfV5IU
	 ut9sMUiJzO6qux0cDRFWT/qqv9Ai5zFaHjLt002X/yqAqvH6I18adMfK/mWY9Amr+3
	 fBNeHPgV0+Wzg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AA7484068B;
	Tue, 22 Dec 2026 09:55:17 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 956CEBF4
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 09:55:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 7B7354068B
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 09:55:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sEJPyANKDuvb for <buildroot@buildroot.org>;
 Tue, 22 Dec 2026 09:55:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 81D434055C
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=62.149.158.131
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=62.149.158.131;
 helo=smtpcmd04131.aruba.it;
 envelope-from=giulio.benetti@benettiengineering.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=none dis=none)
 header.from=benettiengineering.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256
 header.s=a1 header.b=m3jclCqg
Received: from smtpcmd04131.aruba.it (smtpcmd04131.aruba.it [62.149.158.131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 81D434055C
 for <buildroot@buildroot.org>; Tue, 22 Dec 2026 09:55:12 +0000 (UTC)
Received: from [192.168.1.4] ([87.2.175.133]) by Aruba SMTP with ESMTPSA
 id fwaLx7bpLtleFfwaMxJI1p; Tue, 22 Dec 2026 10:55:10 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
 t=1797933310; bh=rQe7PzL9tinjN6g2LqS+AZm9qEjXV2fE9qpVqpsjDTo=;
 h=Date:MIME-Version:Subject:To:From:Content-Type;
 b=m3jclCqgMi9Q5v6rDB7gcTCJjDUODkF2LaYxKF7uhc9GysfQ5c4aZ7zkJGe7kZ4B3
 0GRePMaTxJkxQHj0ulKtV7R7yIawdPvN50e3xuQegiTtwGVr9AxQN98i5d9hj58Udt
 A/cRvBjTOTDuqGOGVltq/KYbKS48CedT0lxvm1KikGAlByziqCn3Rw0zB66ti/CEZA
 5TDtDFJU8A8tqA/Dnq2t4v3FEzaQiuYUzSa67nSz4F+z0YRMPa8q5iKTqe3XE2e5cE
 7BdSG0Zw1WQWkhqQJEkHT0q7r/nj8VQ1gDIctfQ1THv6L/IfvStI6S4FoFC8Up8x5b
 SodKqjUfNGOKg==
Message-ID: <f4fa1365-e1b2-4b9c-9259-e9bddac66323@benettiengineering.com>
Date: Tue, 22 Dec 2026 10:55:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Janne Heikkinen <janne.m.heikkinen@gmail.com>,
 Buildroot <buildroot@buildroot.org>
References: <CAMEJZcFqiiP8YujNxkNXsvvuLSJKBkSey-Tg_=JnJeDmyFniXg@mail.gmail.com>
Content-Language: en-US
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
In-Reply-To: <CAMEJZcFqiiP8YujNxkNXsvvuLSJKBkSey-Tg_=JnJeDmyFniXg@mail.gmail.com>
X-CMAE-Envelope: MS4xfClGH+cFK5O1eBq2TyMnUOElkrU7ZWYxiuzaG/JuPTY+nq7srUifLnF5MehpjH0RY/Qf0RJcft9C7rsHU9ezp54nsBY5OkbIQLMDiTCQtiu2rVEGUxKu
 fZn9b4CFv5O5c7uDtJK5BZ2V8JqIidRyvXHJYM2XGRG2rfKrzgX5lvpT92ecKA6MCiqH7ebjHLsXpbvI+aDuPo/ETBxFXX++CWHG72acbrxRXdC5F2hc0y9k
 F0iLsriC/Q5we+SvtMDXkw==
Subject: Re: [Buildroot] [PATCH 1/1] Add ne10 fork which is maintaned for
 Buildroot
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
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Janne,

On 12/22/26 10:44, Janne Heikkinen wrote:
> Hi all,
> 
> I'm trying to send this with Gmail as I had problems in getting "git 
> send-email"
> to work with Ubuntu 26.04 LTS.

it's a no-go, you need to send with git send-email, it's mandatory.

Best regards
Giulio

> BR,
> 
> Janne Heikkinen

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
