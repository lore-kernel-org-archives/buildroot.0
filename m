Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E01CD606A31F
	for <buildroot@archiver.kernel.org>; Wed, 30 Dec 2026 11:26:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=jHCVIuFM
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2A99180653;
	Wed, 30 Dec 2026 11:26:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3UmdNAbHrlC5; Wed, 30 Dec 2026 11:26:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org CB7FC8061A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798630000;
	b=MJVhJ9WMYTOmN1lXXDfRDB60LgTFHdtWYbakgqkc7sUCyR4affZ/kSptQ7nvdGlC0Fa8
	 y/LyYNrIrRnSTxToM4RlAlc+0E1PGUnpEuaT1Ppa4b85jYMm7dAwbXtfo/DdQfrIQGzle
	 Nap0DktWwo1s17bxIRDZw/3ocDTatdrYyXuSZRijw65Dlsjg+EVYrbEAOUW9pBnVIrQiu
	 4odSr0WGDDULdvv+ilg/hzdmqeETzWHcr8TBssrAYJwZg0lOX9ch8hXsSc+7vMEu5J+Qr
	 rQtwrlxumqQ3pzEDNnKp1xKhMoJ/CGT47Nv8igMc5AKL5tEtKe253HQdlzGOKi6VbmQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798630000;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 Received:To:Cc:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Subject:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:From:
	 Reply-To:Content-Type:Content-Transfer-Encoding:Errors-To:Sender;
	bh=NifKjQM2V+dmwpCFR3fq+vf3wlqdWDPG6prtrwmRx+U=;
	b=OTza6QHG/jZQdAoQeKFNaEsIZp/nmSwuNd1VjGxn+AB2wG5WopOqGFzvMEdrjDZ8VEUh
	 qQMKbVF25Vc77gfwdN8nf31eCdYVJy/ZO5/LsYoBTozwysQLlzpF5IUI6R8iubjiRC55y
	 weCQJ1AEONtyAdkT8YM6bB4VjvMHhGwv/pAKHwRvec9/PngsfHGXvbRVcc86vpbY0uxsc
	 +wPv30SENxzN+q7M+eU5/IUKz2lYMrWDK49FUsYSdoLVfu/EOT0udf5jBpHj88Vh31tCA
	 BFebLTJx3Axh39Meqvib2YKcHcdmlDS/CrHW6X+htPkjAizrfdc2I7MQEPLR+Zh7KLQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1798630000;
	bh=NifKjQM2V+dmwpCFR3fq+vf3wlqdWDPG6prtrwmRx+U=;
	h=To:Cc:Date:In-Reply-To:References:Subject:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From:Reply-To:From;
	b=jHCVIuFMn6ut+4HdRHDbMuJt5sgHZQN/rV7RCYCBAlgk3VL+4RIqfoiC+UyW9t9JZ
	 lr8FoWX08Q89wiXH01JUtO1J1SPMXyqgSdbw//x2xjd/j7o7kqfx4c4AiRMt4dm6VM
	 LjxqkYPc0+IOD8YybLuLtClBOg4KAk72kllAGZwjmcNa7tQqrXrQqnTQqUOk4dU1jw
	 9oZ8VedegM9NsRWdxjO8ZSgdZojCyH/Lni4+WPv7VuiDCz/99/a0w+GJbyGuwpU/oH
	 PK4z4DwxOw1Eacdq1I6QDehtspzhB23AoWBMfYA901Pcehh+XC5NeeTMCiQkuhqAgN
	 V2xywpmXb/bMw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CB7FC8061A;
	Wed, 30 Dec 2026 11:26:40 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2A6F0D3
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 11:26:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0D653606B9
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 11:26:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8mQ0vk5yDtEa for <buildroot@buildroot.org>;
 Wed, 30 Dec 2026 11:26:39 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp3.osuosl.org 8475F605D8
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::634; helo=mail-ej1-x634.google.com;
 envelope-from=yegorslists@googlemail.com; receiver=<UNKNOWN> 
Received: from mail-ej1-x634.google.com (mail-ej1-x634.google.com
 [IPv6:2a00:1450:4864:20::634])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 8475F605D8
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 11:26:37 +0000 (UTC)
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-c5a7fbba3ecso166146166b.3
 for <buildroot@buildroot.org>; Wed, 30 Dec 2026 03:26:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798629996; x=1799234796;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=Ue/HJ2/RpiQK78M0nGAHJdX4fQM/K7enC2yyKcJM/T8=;
 b=oC8WMjAtb6eW+XncffN2apRYowaJWXV5MU0sHkOUdDA99aB3nVxqZJEEVz+2wcWOyf
 Q8H3Uu2+9PDmCQE19jx19TWBSGwqswjL8sL2NJHRNopIjuPtWL8dFOkEV2T63yyoad3o
 w77zDx3ZDfregxX+tCNfrJ9AlfVdwoXu0s8shPQdGu1uBq8jr7fh9CH/WYs2gSFxzos9
 NjC8Ofb33offu/foomL0buGmYuXmNI4cJ38Cio26Y0kJ+S4WeiyusKZTACuGxKYX12+M
 IXIpwvxS3ogYGIJf2cTDpLFczUDyGdjuLsBjzbgxLdddgYjGY6ofvw53PVodORMDSqV4
 TU+Q==
X-Gm-Message-State: AB4q+uH6OffuwDSkRhpzPi9fubqy2dXdi6UeoFHwLPoq7qnC7mzC7ySX
 e53Y2PvNsVuMmcKedK86tLD3Pq+ibuqA6M5I3gH56J1CrxOFJPOYlFMjRSKP6Q==
X-Gm-Gg: AZFdTZfXDCAD66Tyy4+h3LMU+a9P40p0DLjn20+SApdjUUYhVXpK1rvGgGe7BJ8Fmnd
 Cum14qRBByQeSch7c+jY3MR5QrGuZj6B4ntzX00aVdTC7ef4PQ4U1larhGLM34Qegfyd0aqIjeh
 5t7gGiOYG60rgRtmQdKJhLQWhyljCKv/giojkDxVlbSZp2TYyo2XjARxvcny/fdZDT+7lUD7iDL
 kOFNVMsPYQZ1O/fvPQ7UabyOkYBKgBLO29db5Lqosyi60QUmdn3CbhWNOLhuPYtnqVnF8wGn/J/
 CaFMK5g+Z60+DQmXXK46y1kO9GoBZbRczmPW/vGMiDqwc1dlETYxbLkDqYWOeJcUkqb2aRxSBYO
 X0sPTs+zvPWcfrmjZhZCrgNYuYvLZxiy6OH8maqUYsXFluw5avfF6MLwUc8UNl2EklU5gQNrLGX
 K/HS7MRtJ/XbNpU4QqxIYvgyXrIQDDrMAEXYmaw+zRP9oywIbwO6o8vVEo/BN6RkkomjHeoJUhI
 mEQmy7b0P4BYUDLuLX2d5MGxcunUlG53P9NFo8u0xrYqnWi7OCrduHJBAUZlJ/HmObJsfmdlCV5
 SFVOGU3qs3DpioP8HfAp35hKvfEjupzJlVnY8zgkiJD6TYf5e3GSRzSSjiMR9W3STzswN6LKDSH
 ck+SZD3oIF07PSkjguNHa7Tv8qE/wLBFkwYBiR7hWSd4XYMqpRXg=
X-Received: by 2002:a17:907:7294:b0:c59:97f5:bfed with SMTP id
 a640c23a62f3a-c59ea816613mr1476577466b.26.1798629995819; 
 Wed, 30 Dec 2026 03:26:35 -0800 (PST)
Received: from development2.visionsystems.local (mail.visionsystems.de.
 [213.209.99.202]) by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-c599a5f332asm979342666b.40.2026.12.30.03.26.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 03:26:35 -0800 (PST)
To: buildroot@buildroot.org
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>
Date: Wed, 30 Dec 2026 12:26:34 +0100
Message-Id: <20261230112634.2389287-1-yegorslists@googlemail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210140843.1421767-1-giulio.benetti@benettiengineering.com>
References: <20261210140843.1421767-1-giulio.benetti@benettiengineering.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [Buildroot] [PATCH v2] package/acl: fix build with musl and
 kernel headers < 6.13
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
From: Yegor Yefremov via buildroot <buildroot@buildroot.org>
Reply-To: Yegor Yefremov <yegorslists@googlemail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Giulio,

On Thu, Dec 10, 2026 at 3:08 PM Giulio Benetti
<giulio.benetti@benettiengineering.com> wrote:
>
> struct xattr_args is only defined in <linux/xattr.h> since Linux 6.13,
> but musl already defines __NR_getxattrat and __NR_setxattrat, so the
> build fails with older kernel headers:

The autobuilders still hit this, e.g.:

https://autobuild.buildroot.org/results/4bafea5f01f938fcbd225994b37edcef21b523ca

I ended up writing the same fix independently before noticing your
patch, so:

Reviewed-by: Yegor Yefremov <yegorslists@googlemail.com>

There is no answer on acl-devel yet, but as 2.4.0 is the latest
release, it would be good to have this in master and 2026.11.x in the
meantime.

Regards,
Yegor

(Drafted with Claude, reviewed and sent by me.)
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
