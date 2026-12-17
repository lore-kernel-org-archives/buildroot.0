Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 396EC606A31D
	for <buildroot@archiver.kernel.org>; Thu, 17 Dec 2026 04:26:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=SF0YO8s0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OUCf7NzE
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 031DE81F0B;
	Thu, 17 Dec 2026 04:26:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CTs03YY0KuZe; Thu, 17 Dec 2026 04:26:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 52EFF81F19
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797481585;
	b=Vb3algphO3zDSMgoZStSMh9IM2i9tGRXFu7OPJ1Q32/al7K5w3SI5JcKEKxT86Zzf+D9
	 hsVBFbfR2E/fKIfcXxlsfKe0u0f8AJu4lrdG6EJPYoxiFLeLZqTCBZcDwwguGOR3KaJSb
	 7UYTkpFuW1ucHbQ5rZ2SHHVO/2b8Z5Mxa4RGsw0Ind1cmuzaEktyKM3XYUbnBPhxPeO7e
	 3fxsXGgI+Xy8CPMjLoJj1/Y6TOBr/ehtoV/x56j2yeL43nGhsS7jP/KXR4GdtM918qj2M
	 6m9cyYe67l9q7QUkPbqTkeIzotLltQ0vbRU2kfpeQdIVuZnPHgk15P+8mQgV9oUmBfg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797481585;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:MIME-Version:To:From:Date:Subject:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Content-Type:
	 Content-Transfer-Encoding:Errors-To:Sender;
	bh=VGzBGlbCzwsgThBZeRmSsu3iteNyjOcjdDK/EwNxLUE=;
	b=kRjRAjB2zuXDpvMJIAd635bT9ZzwOUs7SoAmdiOz5vUx5JI9Ieu4LqccwTX8tfDImnC6
	 5v45eITJzj8UAhwIYXRqHEg1f2fRyrCDUkeioZ7jfXTk7l8zhJBun7tM0oRiy2u8+Jno6
	 3rL7wDEQLPRz+TMSIqIx7cIFP5pcB1bdVkLpCt47pEKyKguk0TZuCaQ2tT4xbe+kICKxE
	 lgzhYgXVplhd09lFNOpWeR6ZSGulzM6WaAjk7OZ2Zl73wI8Z4PhFNnCHroK11B3qfNfmu
	 bNIBH4JoR1F7dCA1x8fxcpQcAHsbADCr3Sy2gYMZPTqi7sTRjVumq+UBQ1lZsYJd9IQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797481585;
	bh=VGzBGlbCzwsgThBZeRmSsu3iteNyjOcjdDK/EwNxLUE=;
	h=To:From:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=SF0YO8s0iAUIjnIoeoyjV+TC7t4MbmuBpf+hNVuapgz0DwPAvsVUzDDvFpDmXDtIc
	 M6MGcD23aXuGBMB+o1P73L/X7BUpficW1WuFrN7keIsateWjWd7WuycR9SQVji7hwA
	 1txSEtDcevPdLWrvfOpx8A0QdaR1wp9JAkkcb7qUyFK7L0//U9U8zi/mgdPVwJYFw8
	 1GZyajZRWUr8Tct7j4eROBGnKXAiWoggYtBxWYCMBV3Rxxj2OcIXsBvGN16zYI5y3x
	 z97aHKhepjVfMmjaeUBDEf+gPJdPvvG2EHF6vdYymIY83efRVCkvkvdUQ/6vnNg/TY
	 Dkvi2SJrVM9Kg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 52EFF81F19;
	Thu, 17 Dec 2026 04:26:25 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7694325C
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 04:26:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5CA3640CDC
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 04:26:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JWQeghSlDldc for <buildroot@buildroot.org>;
 Thu, 17 Dec 2026 04:26:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7064C40CD0
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42a; helo=mail-wr1-x42a.google.com;
 envelope-from=buildroot.notifications@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=OUCf7NzE
Received: from mail-wr1-x42a.google.com (mail-wr1-x42a.google.com
 [IPv6:2a00:1450:4864:20::42a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7064C40CD0
 for <buildroot@buildroot.org>; Thu, 17 Dec 2026 04:26:20 +0000 (UTC)
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-4ec2a0d4014so73321f8f.3
 for <buildroot@buildroot.org>; Wed, 16 Dec 2026 20:26:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797481579; x=1798086379; darn=buildroot.org;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=UG5wNHjWRUK1B666/QDN0J2lG6/XxaUGJHmWkVjGOJ4=;
 b=OUCf7NzEmFabHNtDll1uToYwGnnwmxDiOcdwAPsomo/om8dVl6fFjWYygmb/xnkYPm
 FTRIIPtreGk8E6qXAMyEwX2+S3SYFuzwLPURnj2YaXaLqsFtqfwbprINRAspwZSlzmdF
 1YL78IUGlFj0d0kL8V9bcGnUMW6YY2Z8CTtB0HiR+s+g+YA4V28csQpw+TK4hiJhMXXg
 1WBgrADhb5QJIMI65IPy6ckF9r7NYqY3sJdqK02sKl26VpjAckezuZA3RCZO+4nEbNzp
 OKunwUZsUEdtx8HdxAOCUAtSqjY1Patmdq3CHGOUQtXMjASg3/k0+h1dm3NpKkckEbQO
 hN0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797481579; x=1798086379;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=UG5wNHjWRUK1B666/QDN0J2lG6/XxaUGJHmWkVjGOJ4=;
 b=Q4q0hLvsh1ogWzm4s7GSCHKek6uX7Fhky/wrCdNs0cjoUVta+byDKAw/ECiTxO6ggV
 70jEel2EHdCh7f+/JgVeAai1A0SToFo7Mm+awDAStLoP2V/pRSVWiatk6+mIx8dmH0k5
 9ow86EXMBHme4Nj+sbp833/kfSosihyw2qiZ99/nHPpZgujNdKkTZSvIdCEpS9zNS7d5
 NFY0ltgPZcb2V/2OnqCW3rKoTWtZful0U8DTItCqYycXZFAGy6MreTxNpb3CnyqKnvmv
 hOFgkXRfLokvxsdpdTGg4gFYtvKSzcjx6U1sKldXXTZEYDfBzP2MMDo8IELSDXn6PBxE
 SVEA==
X-Gm-Message-State: AB4q+uHq51kgF91W17zEO8qRT8JrpxpBN7zSRJd4xXBkeGx3d2vfBUDv
 rBxkMd8n7JzlSEU4uqkwm9P/WRDx9QJGY/etpJZ++DOXb57EtbVrp7yoT/QMcxi4
X-Gm-Gg: AZFdTZeuZbrQ/rNzhBGVIHSI2y9HiBUCOqT32ZkfC1OpBJK9uw1ejapZZLVyhdMcFe5
 AZFu5OZuMxm6s5GMBMMDeZ8ZXZZUHvq/5seijQdESGrNu+7hARMqwQiW85QamyFXbZBnC4gaW71
 kQIOkunC47aLkssIFHx7vLHMjNXZOHzDwbWT/csRZstiPkuJV9o50t+cICZ4dZUIU/u4GdiUxnz
 5E1cyl6gzrBBrVrPo8uEf5vJMZVw+fv4+HkgVcqZ9Zh7F3/Jofbl++YwIhbgVmmwEZR/96jXaE5
 hBX9V4h06PPkQSseowYl041hiDMgybZxIgz+4ldIx7CA4CfSgFOoyv9fn7x+gP17UpUGrc7At91
 WIC2DUfA+R30/eafIbnymjDHOqVpFOb8xo24H/r0PtQg/ejxoaTEwwoPWFEOUEw09zrvXnIubZj
 pbuYb1YPEB7Ip2U8C9Eqq2RXAXOhsWP5UznFTtIANBpVmKha97G3uAHcPMe4gm8nT1u1koQ1Fs6
 PjCyNRoO79BE6SHsyQds0ZjxA9H68zg3xHKf4e0P6iK2BiodRt0I0//hDPmbb6nfWaUkzjuL4Nx
 XbgLdfajIk8HjU4wyAf2Xeg9aUeckv3GuV/4JH0a2rmPV9EUCRSFZg==
X-Received: by 2002:a5d:6f0d:0:b0:4ec:4dad:e43a with SMTP id
 ffacd0b85a97d-4ec4dade5ebmr260066f8f.49.1797481578987; 
 Wed, 16 Dec 2026 20:26:18 -0800 (PST)
Received: from [138.201.205.61] ([2a01:4f8:173:1526::2])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5b89e600sm9373196f8f.13.2026.12.16.20.26.18
 for <buildroot@buildroot.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 20:26:18 -0800 (PST)
Message-ID: <6b23646a.f9aee8e0.33e497.415a@mx.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
To: buildroot@buildroot.org
From: Buildroot Notifications <buildroot.notifications@gmail.com>
Date: Thu, 17 Dec 2026 04:26:18 -0000
Subject: [Buildroot] [autobuild.buildroot.org] Daily results for 2026-12-16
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
X-Spam-Status: No, score=-0.1 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello,

Autobuild statistics for 2026-12-16
===================================

      branch |  OK | NOK | TIM | TOT |
  2025.02.x  |  7  | 15  |  0  | 22  |
  2026.08.x  |  2  |  5  |  0  |  7  |
  2026.11.x  |  0  |  6  |  0  |  6  |
    master   | 28  | 72  |  2  | 102 |

Classification of failures by reason for master
-----------------------------------------------

   host-python-httplib2-0.32.1 | 12
            host-crudini-0.9.6 | 6 
        python-asttokens-3.0.2 | 4 
               linux-pam-1.7.4 | 3 
                   perl-5.44.0 | 3 
                       unknown | 3 
                  chawan-0.5.2 | 2 
             host-libbpf-1.6.2 | 2 
       host-python-pyusb-1.3.1 | 2 
       host-python-uswid-0.6.0 | 2 
          host-xfsprogs-6.19.0 | 2 
             open62541-v1.5.10 | 2 
         python-dateutil-2.9.0 | 2 
                  xxhash-0.8.4 | 2 
                 crudini-0.9.6 | 1 
             dahdi-linux-3.3.0 | 1 
            dt-utils-2023.11.0 | 1 
                    ffmpeg-9.1 | 1 
                      fio-3.42 | 1 
            host-mfgtools-0.02 | 1 
               host-nodejs-src | 1 
             host-rust-1.100.1 | 1 
                host-tcl-9.0.3 | 1 
 ibm-sw-tpm2-rev183-2026-08-26 | 1 
                   iotools-1.8 | 1 
     kvm-unit-tests-2026-04-17 | 1 
               libglib2-2.90.2 | 1 
                         linux | 1 
                 linux-6.6.165 | 1 
                   linux-tools | 1 
                   lmdb-0.9.35 | 1 
                 openal-1.24.3 | 1 
                  pdmenu-1.3.6 | 1 
               pistache-0.4.26 | 1 
    python-async-timeout-5.0.1 | 1 
       python-hyperlink-21.0.0 | 1 
        python-pymupdf-1.23.22 | 1 
raw2rgbpnm-f28b903ca63b4c22... | 1 
             sema-linux-v4.4.5 | 1 
uclibc-ng-test-132c6134d691... | 1 
x264-0480cb05fa188d37ae87e8... | 1 


Detail of failures for master
-----------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
 aarch64_be  |          chawan-0.5.2          | NOK | https://autobuild.buildroot.org/results/2ae31b0f17969925724be8111c936cdff4194602 |     
  mips64el   |          chawan-0.5.2          | NOK | https://autobuild.buildroot.org/results/7927e5cf4a160810dbde173ef4aa719999adb9cb |     
   x86_64    |         crudini-0.9.6          | NOK | https://autobuild.buildroot.org/results/6f7cb985386b7e9a883ed49723679dad210ddde1 |     
  mips64el   |       dahdi-linux-3.3.0        | NOK | https://autobuild.buildroot.org/results/10d5729e0c89b2e091c2dfa59e104e718cf3b5c2 | ORPH
powerpc64le  |       dt-utils-2023.11.0       | NOK | https://autobuild.buildroot.org/results/655fee61e76a4bddebae6028442ed931c619da72 |     
powerpc64le  |           ffmpeg-9.1           | NOK | https://autobuild.buildroot.org/results/bda835ce372c7fc60d689c5d31b16186233cd52b |     
    i686     |            fio-3.42            | NOK | https://autobuild.buildroot.org/results/f86d6869576c2550450a4b9677c4ad163cf57f2b |     
 aarch64_be  |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/0d3b252a6a2b94608529eb719678e4cfcd6637a4 |     
powerpc64le  |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/972c06df4bb0256c7e76caf1271ff6452201ca56 |     
  mips64el   |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/37b6d7b9b75b2f113e36407b72d3819636a94dec |     
powerpc64le  |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/ef7aecbf11b8757f14b96fda4cfb6fc09d5ba032 |     
  mips64el   |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/ea0d6ddac12b17ced1ba2824db569e6af94e2dcb |     
    arm      |       host-crudini-0.9.6       | NOK | https://autobuild.buildroot.org/results/a8e7c67e781bd59911902f08fe36264336457408 |     
    i686     |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/17dcada6c466013d8ed58c907709ce61afd9bfcd |     
  aarch64    |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/a4432f7ea9a20c0abb32620997ff9b2c8c804f52 |     
    arm      |       host-mfgtools-0.02       | NOK | https://autobuild.buildroot.org/results/f8bd14b2462040f0766ceee9a7a2991a7ee0cddb |     
   x86_64    |        host-nodejs-src         | TIM | https://autobuild.buildroot.org/results/1f82848e5d62be0511b2b27004911a66085436f8 |     
    i686     |  host-python-httplib2-0.32.1   | NOK | https://autobuild.buildroot.org/results/4d461ca181f6b27af46d723f386682c037d1a1e0 |     
   x86_64    |  host-python-httplib2-0.32.1   | NOK | https://autobuild.buildroot.org/results/cd988c496f40286611e095c1c8973cf2354005d7 |     
  aarch64    |  host-python-httplib2-0.32.1   | NOK | https://autobuild.buildroot.org/results/aa1d5156c2d1eda8c50593f7ed8c0d1003c7407f |     
  aarch64    |  host-python-httplib2-0.32.1   | NOK | https://autobuild.buildroot.org/results/aafa341488c66ca232f33be2b278aa34d4c61a09 |     
    mips     |  host-python-httplib2-0.32.1   | NOK | https://autobuild.buildroot.org/results/eff4e7f9b1c819d6b8d4a6a4e88d8b908752ef5f |     
powerpc64le  |  host-python-httplib2-0.32.1   | NOK | https://autobuild.buildroot.org/results/89ff193387d914890b32493491150988e82c0f46 |     
  mips64el   |  host-python-httplib2-0.32.1   | NOK | https://autobuild.buildroot.org/results/e27d360b92ea0bed3512049b0ebf574b2079f57b |     
  mips64el   |  host-python-httplib2-0.32.1   | NOK | https://autobuild.buildroot.org/results/4ba655d1bb12a956e9e20239e4062567c6e80f2c |     
powerpc64le  |  host-python-httplib2-0.32.1   | NOK | https://autobuild.buildroot.org/results/2229976fccf06f760d1583a7a754b1cb54fa5e79 |     
  mips64el   |  host-python-httplib2-0.32.1   | NOK | https://autobuild.buildroot.org/results/4cdd5ba4401e875a19e6f18bbccd33121899220f |     
  mips64el   |  host-python-httplib2-0.32.1   | NOK | https://autobuild.buildroot.org/results/4ea19c2c1e7708b9e356716c4c4c14ea1a707432 |     
  mips64el   |  host-python-httplib2-0.32.1   | NOK | https://autobuild.buildroot.org/results/3d5f0498c98cb45ad79cecb60512f8a5c64a3fa9 |     
    i686     |    host-python-pyusb-1.3.1     | NOK | https://autobuild.buildroot.org/results/63b5130e569ddd9eb7f3f93242f1edcc6c2064c0 |     
  riscv64    |    host-python-pyusb-1.3.1     | NOK | https://autobuild.buildroot.org/results/4e4812227978a0fc9839360f8da3769ede899ad2 |     
powerpc64le  |    host-python-uswid-0.6.0     | NOK | https://autobuild.buildroot.org/results/86c8fece5e3c45ea155eb3fc2e7101d7866eda10 |     
   x86_64    |    host-python-uswid-0.6.0     | NOK | https://autobuild.buildroot.org/results/3e1b1e2218faeb56309593d99926b56a1a2b2388 |     
   x86_64    |       host-rust-1.100.1        | NOK | https://autobuild.buildroot.org/results/dbcc6d285ae7d13f5be8db4194d8d91c50dbed1f |     
  mips64el   |         host-tcl-9.0.3         | NOK | https://autobuild.buildroot.org/results/24c8ae01616eb225ee5b00bf388f0079964f7039 | ORPH
   x86_64    |      host-xfsprogs-6.19.0      | NOK | https://autobuild.buildroot.org/results/63bba3659403e4861bb900848ebb84785df121e5 | ORPH
powerpc64le  |      host-xfsprogs-6.19.0      | NOK | https://autobuild.buildroot.org/results/91b13db0993876cd9b4685f79ffae57432b03ad1 | ORPH
  aarch64    | ibm-sw-tpm2-rev183-2026-08-26  | NOK | https://autobuild.buildroot.org/results/6a76aca5e1d889e9cf79d4f98a9dd2cf96b00918 |     
powerpc64le  |          iotools-1.8           | NOK | https://autobuild.buildroot.org/results/2bc77418da2c96bb7b37b8a98c61f9eb95e9c867 |     
powerpc64le  |   kvm-unit-tests-2026-04-17    | NOK | https://autobuild.buildroot.org/results/02370ae45739ae81f4efe6d9193adf9029a5fad4 |     
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/8e6a7d0a1ec2ded3ab6f9dbd2491e3477f7695cc |     
  aarch64    |             linux              | TIM | https://autobuild.buildroot.org/results/ee99d8a71adaf15a62aad9b8508e49bf2f77fb65 |     
    arm      |         linux-6.6.165          | NOK | https://autobuild.buildroot.org/results/4a55d5dfe0fe1a3f1596b1faeb73579a2418139c | ORPH
  mips64el   |        linux-pam-1.7.4         | NOK | https://autobuild.buildroot.org/results/5e1b5fcc380db896a3ecd93990ee657b8f3b0eb3 | ORPH
powerpc64le  |        linux-pam-1.7.4         | NOK | https://autobuild.buildroot.org/results/60c9164b8d35e8215356b6a3ce9f755a046511c9 | ORPH
  mips64el   |        linux-pam-1.7.4         | NOK | https://autobuild.buildroot.org/results/2462325f69ecf351452be5fd61e462abfc5bba05 | ORPH
  mips64el   |          linux-tools           | NOK | https://autobuild.buildroot.org/results/a2da61a1a9bf94ed3e08b90037b7827bd0f3bbb5 | ORPH
  mips64el   |          lmdb-0.9.35           | NOK | https://autobuild.buildroot.org/results/a1063d249eb6c40f0947b12b3aadbbc013749c22 | ORPH
    i686     |       open62541-v1.5.10        | NOK | https://autobuild.buildroot.org/results/7189c84f36078bcf6356af56966fa623df773d98 | ORPH
powerpc64le  |       open62541-v1.5.10        | NOK | https://autobuild.buildroot.org/results/4ae04f028b1a1738b8adfbbed0637f82bbd803b0 | ORPH
powerpc64le  |         openal-1.24.3          | NOK | https://autobuild.buildroot.org/results/c84545a0f11b9d24f3c58ebd14b7586209014066 | ORPH
powerpc64le  |          pdmenu-1.3.6          | NOK | https://autobuild.buildroot.org/results/4f45b0b42f3ed9b26c29836e3ad1dcdca4c7691f |     
    i686     |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/c0a7dd1b02948e66dfc7d92300cc588a49f1da51 |     
powerpc64le  |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/9002a0e226e2ebf977f4ba0dbfa1bc19fda28022 |     
    arm      |          perl-5.44.0           | NOK | https://autobuild.buildroot.org/results/e1e6bcef5bdb9047888039bc60985e8a4abb4cd9 |     
    i686     |        pistache-0.4.26         | NOK | https://autobuild.buildroot.org/results/e757f7ef61a6856b8b22cdd220b050994fd3a8e2 | ORPH
powerpc64le  |     python-asttokens-3.0.2     | NOK | https://autobuild.buildroot.org/results/a28c17af7b3ebe29aba29711c875ff2bb7c6cf0f |     
powerpc64le  |     python-asttokens-3.0.2     | NOK | https://autobuild.buildroot.org/results/d8fab75a7b70b0804e851da9f593c5ae03697d6e |     
  aarch64    |     python-asttokens-3.0.2     | NOK | https://autobuild.buildroot.org/results/4fbe08039ac7cddda75b1c8c70ebbfb649f1060d |     
   x86_64    |     python-asttokens-3.0.2     | NOK | https://autobuild.buildroot.org/results/37db1202c3f2f8bfe1f9b5539a545fc44082fb71 |     
  mips64el   |   python-async-timeout-5.0.1   | NOK | https://autobuild.buildroot.org/results/4fbe659697b5cddac6d616f93316593c0ae588d0 |     
    i686     |     python-dateutil-2.9.0      | NOK | https://autobuild.buildroot.org/results/53bd42d2f59c23d4a218a2850c64a55a082c1f1c |     
  mips64el   |     python-dateutil-2.9.0      | NOK | https://autobuild.buildroot.org/results/e5c142fdcaafd564eb24afd268367a193db086a4 |     
    i686     |    python-hyperlink-21.0.0     | NOK | https://autobuild.buildroot.org/results/c8bdf3defed9645d90bf5799db6ed947742c42c7 |     
powerpc64le  |     python-pymupdf-1.23.22     | NOK | https://autobuild.buildroot.org/results/12765389180d6ff82822c047542aec80387d63f1 |     
    arm      | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/cfb7a5c02214fec30e48488c52729f7a2f23fd79 |     
    i686     |       sema-linux-v4.4.5        | NOK | https://autobuild.buildroot.org/results/ed6a0368a7b4b9f43f1cff19df84b37e559161e2 |     
powerpc64le  | uclibc-ng-test-132c6134d691... | NOK | https://autobuild.buildroot.org/results/244556ae07d4335c07ead6a5d8a7a021c17d8086 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/52503e070b112192b84f9a90ef59ea7e2bb09651 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/b51c44dd2a18b00c1cd1557de99fc38c507fe7b5 |     
powerpc64le  |            unknown             | NOK | https://autobuild.buildroot.org/results/864a4fd48c0049c42261eca73035b7bde7a73222 |     
    i686     | x264-0480cb05fa188d37ae87e8... | NOK | https://autobuild.buildroot.org/results/2bd1285ce6043883beac1bb37ce72e2902bd668a |     
  mips64el   |          xxhash-0.8.4          | NOK | https://autobuild.buildroot.org/results/9268cc3a8a3c4941bb2784afb73700d34680dcbc | ORPH
  mips64el   |          xxhash-0.8.4          | NOK | https://autobuild.buildroot.org/results/0ecc4dbd414c97489140a88ec1f241c20fc63740 | ORPH


Classification of failures by reason for 2026.11.x
--------------------------------------------------

                       unknown | 2 
             parsec-tool-0.7.0 | 1 
                 systemd-262.2 | 1 
               tcf-agent-1.8.0 | 1 
                  xxhash-0.8.4 | 1 


Detail of failures for 2026.11.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
powerpc64le  |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/043592fb5d4e510b9c3cb518dda0d230e0db0ff6 |     
powerpc64le  |         systemd-262.2          | NOK | https://autobuild.buildroot.org/results/fde2617198296b36f4f318c94f2cb97ae9b4d5e7 |     
  aarch64    |        tcf-agent-1.8.0         | NOK | https://autobuild.buildroot.org/results/b482e980135ac0f832bd54d89843fdb4b5b4adf1 |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/b689f5ef3e2fc24ad61a1f7e2e5773b5a6770901 |     
    arm      |            unknown             | NOK | https://autobuild.buildroot.org/results/0ea6bcd9b050be6fea98e399fa63ee83ae48548a |     
    i686     |          xxhash-0.8.4          | NOK | https://autobuild.buildroot.org/results/15db5aca575e88076eed908e0162d100b0cd3ead | ORPH


Classification of failures by reason for 2026.08.x
--------------------------------------------------

             dahdi-linux-3.3.0 | 1 
hare-dbus-e9a89f8bc5ce783fa... | 1 
                   k3conf-v0.4 | 1 
               llama-cpp-b8117 | 1 
                       unknown | 1 


Detail of failures for 2026.08.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
  mips64el   |       dahdi-linux-3.3.0        | NOK | https://autobuild.buildroot.org/results/64d4a04337398c517b963593660ad861279d0d08 | ORPH
   x86_64    | hare-dbus-e9a89f8bc5ce783fa... | NOK | https://autobuild.buildroot.org/results/7618881813effd1c7aea186e37b1549aaae23af1 |     
  aarch64    |          k3conf-v0.4           | NOK | https://autobuild.buildroot.org/results/d2090f29471c7201312e1f893a66374272123b67 |     
    i686     |        llama-cpp-b8117         | NOK | https://autobuild.buildroot.org/results/7ca9ac0f454b08d4b9c618ecb6dca15951ef5089 |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/4eb173e3074b3b91d4e50c4dea19b8602f115b3f |     


Classification of failures by reason for 2025.02.x
--------------------------------------------------

        host-python-lxml-5.3.0 | 2 
                memtest86-7.20 | 2 
                   perl-5.40.5 | 2 
                  clamav-1.4.3 | 1 
                flannel-0.26.0 | 1 
            igd2-for-linux-2.2 | 1 
                 libgee-0.20.6 | 1 
               libnpupnp-4.2.2 | 1 
        ltp-testsuite-20250130 | 1 
               pcsc-lite-2.1.0 | 1 
           python-zlmdb-23.1.1 | 1 
rtl8812au-aircrack-ng-b44d2... | 1 


Detail of failures for 2025.02.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
powerpc64le  |          clamav-1.4.3          | NOK | https://autobuild.buildroot.org/results/d2b801c7cefea7d37c07a58cb62a95b138173d55 |     
   x86_64    |         flannel-0.26.0         | NOK | https://autobuild.buildroot.org/results/8198008d6c11254ccdbb45bff83f97ed0f69b973 |     
   arceb     |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/c870aba67bd2c397652ab668ce682c5e9a84e900 |     
    i686     |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/06f7c6a0acfc33a7e396dec531cf5b3d73efcc32 |     
    arm      |       igd2-for-linux-2.2       | NOK | https://autobuild.buildroot.org/results/17c5f37612187a2c80e1ec31cbeb4659a765bab5 |     
   x86_64    |         libgee-0.20.6          | NOK | https://autobuild.buildroot.org/results/845b2ff8da8a7ba519c6d3e6a93b74beee97f084 |     
powerpc64le  |        libnpupnp-4.2.2         | NOK | https://autobuild.buildroot.org/results/bf54a04ad3a33dc9b4cceb81c3694d4a90ddfc9e |     
   x86_64    |     ltp-testsuite-20250130     | NOK | https://autobuild.buildroot.org/results/cd475e8022e500eee0b5c53bec9213dc4fbb6238 |     
    i686     |         memtest86-7.20         | NOK | https://autobuild.buildroot.org/results/28650bba374d334dc7eb1c61303478525b96d572 |     
    i686     |         memtest86-7.20         | NOK | https://autobuild.buildroot.org/results/aaa02eb69a9853aea75bdbcda18f3af585ca9001 |     
   arceb     |        pcsc-lite-2.1.0         | NOK | https://autobuild.buildroot.org/results/542f38a20704f41f8eb8a235f4557b3facc3ca0b | ORPH
   arceb     |          perl-5.40.5           | NOK | https://autobuild.buildroot.org/results/2f4b5b5bab0b4ca8b9f6224ac481e6e055ccba16 |     
   arceb     |          perl-5.40.5           | NOK | https://autobuild.buildroot.org/results/e6aea61e551220451516670828ec42ec0ab8032b |     
    i686     |      python-zlmdb-23.1.1       | NOK | https://autobuild.buildroot.org/results/8472b32a9181031de04301888024fe360a39cf0f |     
   arceb     | rtl8812au-aircrack-ng-b44d2... | NOK | https://autobuild.buildroot.org/results/4df9e5cec268ac43a841c06883e8ba8b4ef855f7 |     



-- 
https://autobuild.buildroot.org
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
