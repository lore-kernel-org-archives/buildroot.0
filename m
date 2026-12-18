Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FE90606A32D
	for <buildroot@archiver.kernel.org>; Fri, 18 Dec 2026 17:27:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=inr93Cgy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jVpRr0HY
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 69DBA81E68;
	Fri, 18 Dec 2026 17:27:35 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 9yyoVoQnEl4t; Fri, 18 Dec 2026 17:27:34 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 89F3181E79
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797614854;
	b=lDMJlUx8LV+lc+ldL140GEzuotkcfn2jjEbG/1gQwtuE3WsulPkE76eNljHGxV7p+9it
	 EaHTONk0CCUxNLkbTayRSf5/DxnHXUNkOZPh0TLFUwLOM14LJ5G5/2dsf7CyDVEAoog31
	 3lhLt0pDHxWAAltHQc7UkJ152bkkfXUlqAGNNx70a4M8zpUkSFv4OiFQk6XRO1auOuL+z
	 OLYgjpV0/MeOXYHQQ3J6+Iw/5f/YdkSrPsSI3MGNWgidYgfldtRUuvfeM0FX3IfaHlHco
	 EQ7o0CsPnzm/T6IQk0W4GFaE0XViRp2hrLg+1HWFD060opEqqkfY4P8oiLBJ/9oANdA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797614854;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:To:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Errors-To:Sender;
	bh=rByZZaqkl0UFMCGlpCgyZ6HHn15Pb0KZ0+EDbKtHTV8=;
	b=XUK2EB4l81/vA/OzLdhe51WvoNsDTUpdCt3MelL+ArK0SwQkX0fKcJ4w6Ucjck3BFhSf
	 8C4HbnA/jsgrSCshE0DTvtftCBqfuHFoIxWuDzXv8gum0Y1mfztWlH3sZ8hP3KoivSpWb
	 bZijUdR6z9if3uOMWMJbB7Fbw3cbWx6n8o1N0/TO83+TYpU12rh96226HiLww8w//kUx5
	 37De3ANugdu0dhT6ijEshI8REVqxmMyxH+PrQL9tdtL3MsFgrY2MLK++RExNR0pMHIiWl
	 ojTZfgAnYe3gEFbf+Ddh1PbzEpHRoNyhD+E0cV5Z3cyQLQKcwwWKz34cUP7ZjRuhtNQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797614854;
	bh=rByZZaqkl0UFMCGlpCgyZ6HHn15Pb0KZ0+EDbKtHTV8=;
	h=From:Date:To:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=inr93Cgyc0C3Wlav61lvzGjnwLdvoS1L2SQKSQW3rpgFkI12rMWxXfmMPt/IFvnQ2
	 W5JdiAoBhvA67w5kvleEZclJgc+tNHDYVvHqgEu+QzlZncIXkg7FLwCiIFB73RqS8C
	 YpA2lbb7VCbN0tfBONtkv/sDeMMv1JZ6U0vFNlR7YBK2+d4zyr2gcWBA5mhooPos9r
	 zLjKfCsD/4eajJN5Fdq9uayrP3hUA0XtNXEnC42MrRT0ggRdD61wcN7WQh0C6TRwLW
	 jO5re2b7Aa1li6ZvZlzv0vFSlDWGW5bYtLfJT8+GYsn4yrzaGwu3AdCSeZRHaghyNL
	 mF0NnImcas07A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 89F3181E79;
	Fri, 18 Dec 2026 17:27:34 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 784D7169
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 17:27:33 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6AA79606E9
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 17:27:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2Ir_OyZbtRzj for <buildroot@buildroot.org>;
 Fri, 18 Dec 2026 17:27:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 668A8606D7
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::62c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::62c; helo=mail-ej1-x62c.google.com;
 envelope-from=janne.m.heikkinen@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=jVpRr0HY
Received: from mail-ej1-x62c.google.com (mail-ej1-x62c.google.com
 [IPv6:2a00:1450:4864:20::62c])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 668A8606D7
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 17:27:31 +0000 (UTC)
Received: by mail-ej1-x62c.google.com with SMTP id
 a640c23a62f3a-c5678b92ac1so326530766b.0
 for <buildroot@buildroot.org>; Fri, 18 Dec 2026 09:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797614850; x=1798219650; darn=buildroot.org;
 h=content-type:to:subject:message-id:date:from:mime-version:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=RAbsG4fQnyvCQmbrb5PhRSFnQEN+vNrD0zzdznPhcW8=;
 b=jVpRr0HYW4tLLY4Egj81IEGBe3CuHZUXKXpsXPg6cWRdy6kTGIoBBCCEkut++jR/wx
 kWerlQAgpEA1qn3oCE/zOBLjZiowdu9U/4yHfIKsnlSYAwI8BpbW3bbeqRBRfxs8eeEh
 yedrOLUEnowex80SfytdzeotLbZWyyEMNyKEeRohB3HiFlt+os8ocKBoad8nk7tqfbNj
 IYiEN4+C3K3rEylGXnUqgWl9nXAQsf4NS2H53zY8Tyq96OAKInf2O5gHsfbTPCBolzIO
 WrZW2kjz7xtVQs2Ovyf6ZwiQsJuu5lzSevXZb8b4tHAgHKxLZFPpE6UlbcPN+egFSuoT
 T2fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797614850; x=1798219650;
 h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=RAbsG4fQnyvCQmbrb5PhRSFnQEN+vNrD0zzdznPhcW8=;
 b=Ww11msXsSFVz1t6OBiMQHe+1XmXB26h7VHJXgkx08FiClsJQGlQpwau4nj/pFhaPib
 xVBQYQvB14NYhAB84r/F5R24yD5HSrJ2MIV5O6Nfv7nvK8PMCu0+ZW9C8EFS8U+hMNhM
 mY3Y2bd5qJqRW5Gbcvwyo6dAASj3oRn3M5i00XUVEH/bDfRcmSKAT9l5neHYVIuyN+RL
 IQUqmWbqfZX83B8iDUywUFp0J3JrnoQ/NoKzIo6hmWL+usEh0QDZSUcPRnYiK44aQEEQ
 mDd9/FDPhsvYqCPGqQNOAbUx6oZeef74lyaGbCc6Yol1luaHmW6bH1hcfnU1WKqythIF
 WtGQ==
X-Gm-Message-State: AB4q+uHo/S3tApaXc3RE0/+Rh5KQN42ldoNij59uPTI7cUdd8xmKWzjs
 PShxPSofaW+gsgckxW+BWFKTSqjWEPWHkEeh1zy+oVD//IyP8pLFkHh2C9upEnwx8NdpVpcNMM+
 9CyrQtwFbpl39EoQJlJn/NweE7Ah21iwBJWf+Lnc=
X-Gm-Gg: AZFdTZemMkvVAa1muMQLE6xwAyG9RhtoMkaXG1OqGTpaoA6DLZoDR7UmfPH1TBBfI9T
 GQwJ3HQdpqREH8CDp9M4hjby811DAxFXv6R55kpclmgoq8Y/PvxHbCmL0oXNBV7Vn/xJzbIoY1M
 naYtw/biIed0za404b1ckKE/PE3OiAnvNRDgg3XX0PbkbS0KOoWOYCrMi0ZjT73Yg64jyYMFHHZ
 27DPUxd1PlI64+RxZtRcR1OYHebExKrRTDTH1aiwJ7AOccjhhqi6qWKd3XhJXf+4IWfaRimbDT7
 haJ4awj4u34asHnD/h8fqb3Bh5ZPq1TnAa954Ql78mOZm6k90UKUfyCoLkIrJLXdIW2q35aE06n
 vDuhuMMufuxxZ2VtEu+Kx13Po9xTrDd/rDzVGUoPDmNMSB3BFgO8I5y8e990FEc+g2HCiEk0qQc
 o/uumJaDn+E8I=
X-Received: by 2002:a17:907:3e0b:b0:c4d:2f6b:435 with SMTP id
 a640c23a62f3a-c56a3700141mr475673866b.18.1797614850085; Fri, 18 Dec 2026
 09:27:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Janne Heikkinen <janne.m.heikkinen@gmail.com>
Date: Fri, 18 Dec 2026 19:27:18 +0200
X-Gm-Features: Aa3M54p_u-bHlP9uu3CxNVB4G24Lw2kC7V9bR_iwlO7Em06SSgnyZYNo5M5STx8
Message-ID: <CAMEJZcGUX95Z66r=y-QN+Dcp1EGw_NynvtA4zGKaH4yFjX-w4g@mail.gmail.com>
To: buildroot@buildroot.org
Subject: [Buildroot] Return ne10
X-BeenThere: buildroot@buildroot.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Discussion and development of buildroot <buildroot.buildroot.org>
List-Archive: <http://lists.buildroot.org/pipermail/buildroot/>
List-Post: <mailto:buildroot@buildroot.org>
List-Help: <mailto:buildroot-request@buildroot.org?subject=help>
List-Subscribe: <https://lists.buildroot.org/mailman/listinfo/buildroot>,
 <mailto:buildroot-request@buildroot.org?subject=subscribe>
Content-Type: multipart/mixed; boundary="===============5934837847715372753=="
Sender: "buildroot" <buildroot-bounces@buildroot.org>
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============5934837847715372753==
Content-Type: multipart/alternative; boundary="0000000000009516250662ebd209"

--0000000000009516250662ebd209
Content-Type: text/plain; charset="UTF-8"

Hi,

I think ne10 is still very relevant.

https://gitlab.com/buildroot.org/buildroot/-/work_items/203

It contains hand optimized routines which don't need any maintenance as
long as
they work correctly.

BR,

Janne Heikkinen

--0000000000009516250662ebd209
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div><div>Hi,<br><br></div><div>I think ne10 is still very=
 relevant.</div><div><br></div><div><a href=3D"https://gitlab.com/buildroot=
.org/buildroot/-/work_items/203">https://gitlab.com/buildroot.org/buildroot=
/-/work_items/203</a><br><br></div><div>It contains hand optimized routines=
 which don&#39;t need any maintenance as long as<br></div><div>they work co=
rrectly.</div><div><br></div>BR,<br><br></div>Janne Heikkinen</div>

--0000000000009516250662ebd209--

--===============5934837847715372753==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot

--===============5934837847715372753==--
