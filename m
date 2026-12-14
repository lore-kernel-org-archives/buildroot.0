Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8F34606A31D
	for <buildroot@archiver.kernel.org>; Mon, 14 Dec 2026 08:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=buildroot.org header.i=@buildroot.org header.a=rsa-sha256 header.s=default header.b=DY7vMLJg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BQPEZaSm
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id C2ABD80C98;
	Mon, 14 Dec 2026 08:57:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id v8JIkdMWgfaW; Mon, 14 Dec 2026 08:57:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9BE8F80C7B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797238637;
	b=RmRI+EuLOjg7QKgLBUp2w+TfQRUqVh/0TAUr5nZGXjLW8OZIyoQuuz6cP3uQ+YENHSGu
	 qV1GDmm70v5zNO/RdzOBANFvKqNUj7FKnX+o8451CubSt+4JN4RVVccw8JMW/kdpH/2H6
	 V7nZB8QEkoMSXXFL06dCmrtARqY9Ah2CMu3X3lRB0PROxK6o+DOASmGi09KAjugCVUvdj
	 52lXwhchBuibvZ298XCbMHBZbXXiEM0VuqIvUYQXSFh2lTVRSEZfeI2F2NYalxWIwxKX8
	 vYKcnWCe6sR3GDtYh75r7eQUqEJ2RCYIJxhRakju7rcLBEMmCZGnrgLeTr6Q0ZTYSYw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797238637;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Message-ID:MIME-Version:To:From:Date:
	 X-Mailman-Approved-At:Subject:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Content-Type:Content-Transfer-Encoding:Errors-To:
	 Sender;
	bh=4Ef7nL3nAS1FsmMUEcDML9zthCzSKo91aCD+r+TH2kE=;
	b=cvOTlYa2KEwXZNoYtJR5q3GHlyWJJwo/cy8WKqXTwUnBEvNcCwv5J5eJnibyJspRcqxF
	 6igNt2Nq5QAXqZ400W8ECVa1o+pPPjJp4EGX/dIE6K7PGT5ngw9Bj15c1IBEaPDkn5N7i
	 BFNaeiJBSz8fjcBw6TiIDPzMTd54boLyvurwzPfwpTHKjrqWJg8EYZoXJrrUmstWzP8PH
	 l1fJGrPXVnYDpeiujH24Za0bB5uUQnIorlTDKI2nRuYulQqoke1rZso3Kqfo2Otbb1SjD
	 BBRY/PxtlVuo6UbAwPRf1ywujBHlkjbK3J+tGQqeXPPNOo7cQLdOET8clAjJ+UPfsLw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BQPEZaSm;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=buildroot-bounces@buildroot.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=buildroot.org;
	s=default; t=1797238637;
	bh=4Ef7nL3nAS1FsmMUEcDML9zthCzSKo91aCD+r+TH2kE=;
	h=To:From:Date:Subject:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=DY7vMLJgxcvIjpEiIUqazPhl2zJf1JrKtuhRNCCjwaCNO6Y4LDds0d0ie6dNcXLOl
	 pu7L3GXoMWdlTfd3aXOb6y7LkWuJ5W/4lyWezq3DIRX5fcU3aydMZXvAVy2Lo+B+OL
	 iVl3aI9QEXmTbnvf7d8BOEQv+3nQr7caYk35oe/OdDJvmXr6z20Rar1v8ldJlC8azB
	 DRbuLhUE3/gIks07Er/pAhGNMifocd5JdKfvNPh9SzRoCshocHuHG7qMZjcdxAesXv
	 LgVvvsMjV6fnhemT05NGWhNBzyEe/ELy4Dm4TJW7vpKsULTe+yiAbAhRv5F5AjnC5C
	 fsQCI7BqKgWig==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9BE8F80C7B;
	Mon, 14 Dec 2026 08:57:17 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id B4106105
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 04:35:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A452580E5B
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 04:35:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id YsdxMJaQWZd1 for <buildroot@buildroot.org>;
 Mon, 14 Dec 2026 04:35:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 28ECA80E4A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::32b; helo=mail-wm1-x32b.google.com;
 envelope-from=buildroot.notifications@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=BQPEZaSm
Received: from mail-wm1-x32b.google.com (mail-wm1-x32b.google.com
 [IPv6:2a00:1450:4864:20::32b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 28ECA80E4A
 for <buildroot@buildroot.org>; Mon, 14 Dec 2026 04:34:59 +0000 (UTC)
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-4bc1b6e4ef0so29131615e9.3
 for <buildroot@buildroot.org>; Sun, 13 Dec 2026 20:34:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797222898; x=1797827698; darn=buildroot.org;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=hHo6MTpVjodbkyuNYJ7s3fFcKtWz19c1IOyUtZdApzY=;
 b=BQPEZaSmaHFTA2ZJ8VRHHokuwVfiHTvHuaPUd652ml8hdWV3tA1K/NOMjX0QPRuHOj
 J7rkYBKmZecyWyBQn2bkup3Ur8nhHufU83BIMMihQABvfVCHWMTXRriZsQ3eV6MxS3WR
 Ad/UWwFRn1R/eKa5XPBYDQFRr5GrkGVyaIWE8kn9qTnfoMbDsQ+NElXjJAiSsqTeuu9V
 876KruF7aL0DdnZRV12g3qjySbLYMAE4kuswRsGaRls7lWDZ2Fak6w4Wq/oqaOHZC8n1
 b0lD4NG5KtbPTcIftdt3l3lTgsNl8T9piC6aCgpqBm9IVu4BHUarezooWXlnPuhdb2M3
 pyLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797222898; x=1797827698;
 h=date:from:to:subject:content-transfer-encoding:mime-version
 :content-type:message-id:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=hHo6MTpVjodbkyuNYJ7s3fFcKtWz19c1IOyUtZdApzY=;
 b=iem+4kXsbLNabyQe6We8IvPZmP2CLFCKcB3gqP1nJ3S0eLQJB2oAw8cE4k33uj3Jcb
 ds3kZhG9s2OX368m9j1yWNpxlocZB1W8KCvd/aXDj2LvUWNKEtvxwrcGubJdN+DhMmpQ
 Kj4zkKOkm9VLZ9jJAiWLvv+oCZp1teO36d+Vo08C0DXgipEcYuNRouC0TjJzyZvuzEyx
 YfMGb0LtgS9BviRSTS2mqRsIpZO6P0rM5E389uhD+0B08COi8wB1Wemt1uFZ1AuNToEf
 u3F8ZNGSPbthTxOlDg/6ciNWxFsbb3SQRE6LgxQg0ZKSHkmzMz4EXPbxZOAocijaoAFE
 yjZw==
X-Gm-Message-State: APuU4Z+5Igkj0+5r1SwB2d28fT0swiCDKHbe4rRypctnrx6eN5WOzhvC
 pT7jXfpGZPUZlggF7zPRLJkWQSflXNjYL6z3DqakwB35UE9FarkP5i/Tk3rPM5RH
X-Gm-Gg: AZFdTZcf25b3/TQQHqy+sS7rbuWPILoPErskKOlmvrarhS8RA38zuJyLwDhXCMrSdHr
 1SMkqIVkLOmh70vHzQ+bbHu/UBUHoklWv33gr5ph4DwfyGm9I0NNIm0XPBi6jHlH2ydlzQan6pp
 AKK2YHuulE84GwswoRxol2pvAtsdP/O6molXyX8aLxIwyh8ijQ23DOhdkadQB/Yf/o9bFTzEL67
 lHEXOf8xv2CruX0DvOI5cByHJbkyjcrG6eN9GQVeIPuzknTJDkPRSgvOTb9MUNdmfpAdGj5K4Ka
 xY+7A8Uxd782KaH7WO7gdEPunEcqq0teulikhA5tPYhS9bVzffEVHGYAYVsCtXVx5kJuDCG/3iS
 BRfmJ+lBxgv4ENrTk9ARw/DfUFZ/u1rHKvn3l4GGRXpXlHZQR/JOKGzv571jjrWsCUNiNz4qt82
 4cUuTdCdojoeZ9g21EjmbHnEvY3WQXgRlKRTguMtVTBQI1JqXac5tANewFaowuG5vDWA5trPD24
 +MP+UvCLHV2hMNGUZS/yDvlo4BNgrPnW+PidOzpu5PW8s4GgoUbvD+f9lOIWTOXrVFTIjJOn2Sy
 I6d9fr4VQ6jCVogQIfQwO5lWKhy+9WKI
X-Received: by 2002:a05:600c:83c9:b0:4bc:8888:bef8 with SMTP id
 5b1f17b1804b1-4bc88d50b55mr53889735e9.35.1797222896271; 
 Sun, 13 Dec 2026 20:34:56 -0800 (PST)
Received: from [138.201.205.61] ([2a01:4f8:173:1526::2])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd7ee59b77sm77044275e9.11.2026.12.13.20.34.55
 for <buildroot@buildroot.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 20:34:55 -0800 (PST)
Message-ID: <6b1f71ef.2c9ae57e.82b1a.6129@mx.google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
To: buildroot@buildroot.org
From: Buildroot Notifications <buildroot.notifications@gmail.com>
Date: Mon, 14 Dec 2026 04:34:55 -0000
X-Mailman-Approved-At: Mon, 14 Dec 2026 08:57:16 +0000
Subject: [Buildroot] [autobuild.buildroot.org] Daily results for 2026-12-13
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

Hello,

Autobuild statistics for 2026-12-13
===================================

      branch |  OK | NOK | TIM | TOT |
  2025.02.x  | 15  | 14  |  0  | 29  |
  2026.08.x  |  3  |  8  |  0  | 11  |
  2026.11.x  |  5  |  8  |  0  | 13  |
    master   | 42  | 62  |  0  | 104 |

Classification of failures by reason for master
-----------------------------------------------

                       unknown | 5 
             open62541-v1.5.10 | 4 
             host-rust-1.100.1 | 3 
raw2rgbpnm-f28b903ca63b4c22... | 3 
                    lua-ev-1.5 | 2 
python-remi-2022.7.27-37-g1... | 2 
           uboot-tools-2026.07 | 2 
                  xxhash-0.8.4 | 2 
                     acl-2.4.0 | 1 
am33x-cm3-fb484c5e54f2e31cf... | 1 
             can-utils-2025.01 | 1 
                 dovecot-2.4.5 | 1 
                    dpdk-26.11 | 1 
                 e2tools-0.1.2 | 1 
        edk2-edk2-stable202608 | 1 
             host-libbpf-1.6.2 | 1 
    host-mender-artifact-4.4.2 | 1 
                host-tcl-9.0.3 | 1 
        host-util-linux-2.41.6 | 1 
kismet-52bcb902e36b2df1562c... | 1 
                 lcdproc-0.5.9 | 1 
               libglib2-2.90.2 | 1 
                  libva-2.24.1 | 1 
                   libzlib-1.4 | 1 
                   linux-tools | 1 
               luasyslog-2.2.2 | 1 
               madplay-0.15.2b | 1 
            micropython-1.28.0 | 1 
                  netsurf-3.10 | 1 
  nxp-mwifiex-lf-6.18.20-2.0.0 | 1 
                    olsr-0.9.8 | 1 
                openntpd-6.8p1 | 1 
             parsec-tool-0.7.0 | 1 
                  pdmenu-1.3.6 | 1 
          pkcs11-helper-1.31.0 | 1 
               procps-ng-4.0.6 | 1 
 qcom-db410c-firmware-1034.2.1 | 1 
            quickjs-2026-06-04 | 1 
         s6-networking-2.7.0.4 | 1 
                safeclib-3.9.1 | 1 
           sane-backends-1.4.0 | 1 
sunxi-cedarx-b8f52d913f7372... | 1 
                tpm2-tss-4.2.3 | 1 
trinity-v1.9-82-g294c465226... | 1 
                 uclibc-1.0.60 | 1 
               valgrind-3.27.1 | 1 
                     zfs-2.4.5 | 1 


Detail of failures for master
-----------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
powerpc64le  |           acl-2.4.0            | NOK | https://autobuild.buildroot.org/results/e28a21775f6cb3046e9b0062ff1759385369e2a8 |     
    arm      | am33x-cm3-fb484c5e54f2e31cf... | NOK | https://autobuild.buildroot.org/results/7162a5a19347d60678136439579a91546ab56d90 | ORPH
    m68k     |       can-utils-2025.01        | NOK | https://autobuild.buildroot.org/results/a89f5b7b040127d239d07c8d8f4b148ec8b418af |     
    arm      |         dovecot-2.4.5          | NOK | https://autobuild.buildroot.org/results/c16496107ee00eb3a51ce315b3738a6db08b77c1 |     
  aarch64    |           dpdk-26.11           | NOK | https://autobuild.buildroot.org/results/3f17caa4c40b82bca3bab0dd86baf61a9d317188 |     
    arm      |         e2tools-0.1.2          | NOK | https://autobuild.buildroot.org/results/0f83f6858092d10e8b7478121060ad650869dbb2 | ORPH
   x86_64    |     edk2-edk2-stable202608     | NOK | https://autobuild.buildroot.org/results/3c04f0c6ba7e689a98bbec0583d7acc6be97bc3a |     
  mips64el   |       host-libbpf-1.6.2        | NOK | https://autobuild.buildroot.org/results/7705d5f221297ad69b2c182c8262b075cbc430e0 |     
  mips64el   |   host-mender-artifact-4.4.2   | NOK | https://autobuild.buildroot.org/results/b96ae5b6e275e1e1656aec77778e1a764c58bdd5 |     
   x86_64    |       host-rust-1.100.1        | NOK | https://autobuild.buildroot.org/results/511cf8c6e5d4a33d2310dbe0953145359375a830 |     
   x86_64    |       host-rust-1.100.1        | NOK | https://autobuild.buildroot.org/results/30a8b19db1da7588f5019c026a8da3fedc95079d |     
   x86_64    |       host-rust-1.100.1        | NOK | https://autobuild.buildroot.org/results/1bbd191569124b00b4155e52a45d71aff1a8d9c8 |     
  aarch64    |         host-tcl-9.0.3         | NOK | https://autobuild.buildroot.org/results/13c52fb65dcce091409cfbab8b493e097ef07efb | ORPH
  mips64el   |     host-util-linux-2.41.6     | NOK | https://autobuild.buildroot.org/results/929034dd7a9078b0812d3f6e0abde11f7c4499bd |     
  mips64el   | kismet-52bcb902e36b2df1562c... | NOK | https://autobuild.buildroot.org/results/32ed268c837efae6be3efad2d9c0af469677706b | ORPH
  mips64el   |         lcdproc-0.5.9          | NOK | https://autobuild.buildroot.org/results/31f1550c77fd7d3525a35b3f43851f54a0378b6c | ORPH
   x86_64    |        libglib2-2.90.2         | NOK | https://autobuild.buildroot.org/results/fd8109689405ed08ae882a73c4fbc759d0a1c346 |     
  aarch64    |          libva-2.24.1          | NOK | https://autobuild.buildroot.org/results/a6df905e8ca091f5bc4632844aabfbeb4c4d509c |     
   s390x     |          libzlib-1.4           | NOK | https://autobuild.buildroot.org/results/967c1ca38ad4aa56ee1304f37563262cbfd7e51b | ORPH
    i686     |          linux-tools           | NOK | https://autobuild.buildroot.org/results/f2c48b82175af57cbe35633077e2344097a5788f | ORPH
    i686     |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/8f394cd448066cb83fe1e916b86ee5771a470f83 |     
    arm      |           lua-ev-1.5           | NOK | https://autobuild.buildroot.org/results/b082f0aad75409222d34eb6a3518c8250405c65c |     
    arm      |        luasyslog-2.2.2         | NOK | https://autobuild.buildroot.org/results/e91de4fc5ff4bbedaf9aaf67167446cb2377d734 |     
  mips64el   |        madplay-0.15.2b         | NOK | https://autobuild.buildroot.org/results/c078b55a95e37055cf760e3729e0645be1a2c4c1 | ORPH
powerpc64le  |       micropython-1.28.0       | NOK | https://autobuild.buildroot.org/results/a642cac5a0844b238f9f829fe7f9ac2d67516f89 |     
  mips64el   |          netsurf-3.10          | NOK | https://autobuild.buildroot.org/results/cfc5fbe441c66ea7c4c629f1eef5ee29805d02e0 | ORPH
powerpc64le  |  nxp-mwifiex-lf-6.18.20-2.0.0  | NOK | https://autobuild.buildroot.org/results/3d88c041472bf38649727bd64faf0ce0ebdad5a2 |     
  mips64el   |           olsr-0.9.8           | NOK | https://autobuild.buildroot.org/results/01db8aed382ef9fbed10766b3d44f723c3745ef4 | ORPH
  mips64el   |       open62541-v1.5.10        | NOK | https://autobuild.buildroot.org/results/2a0c7036255220eeb49034d5db748b2cc1189033 | ORPH
  powerpc    |       open62541-v1.5.10        | NOK | https://autobuild.buildroot.org/results/e49daf94e1091bdb0e2599af27f5c465ce1926a0 | ORPH
   x86_64    |       open62541-v1.5.10        | NOK | https://autobuild.buildroot.org/results/24caf5f7bbdb2779098772744ecd095ef50261f5 | ORPH
   x86_64    |       open62541-v1.5.10        | NOK | https://autobuild.buildroot.org/results/bc34e8de12cff463d4178d5047376b22b1acf2be | ORPH
powerpc64le  |         openntpd-6.8p1         | NOK | https://autobuild.buildroot.org/results/235ed374fdd14c7094c3c1a4934d216f90b0c255 | ORPH
    i686     |       parsec-tool-0.7.0        | NOK | https://autobuild.buildroot.org/results/6c741e251a6d981e730fa15ee73d2e7572e5a48e |     
    i686     |          pdmenu-1.3.6          | NOK | https://autobuild.buildroot.org/results/e6cd1861ad1e045adf59f7a03f35d45cdc4ce08f |     
  mips64el   |      pkcs11-helper-1.31.0      | NOK | https://autobuild.buildroot.org/results/536e5dbabdb45973e537d593f5c7c13fa13008ef | ORPH
    arm      |        procps-ng-4.0.6         | NOK | https://autobuild.buildroot.org/results/9feea39c9e1f3957df1046978785c293e44d0d19 | ORPH
  aarch64    | python-remi-2022.7.27-37-g1... | NOK | https://autobuild.buildroot.org/results/7dfdbec0ba807e5988e69dce4d3e0ccab78ce9a6 |     
   x86_64    | python-remi-2022.7.27-37-g1... | NOK | https://autobuild.buildroot.org/results/65260dd1312d2f516ec9b91118bc66a10ac02b67 |     
   x86_64    | qcom-db410c-firmware-1034.2.1  | NOK | https://autobuild.buildroot.org/results/34cdbafdc6f552b6fb551202503a349544b7bf44 |     
  mips64el   |       quickjs-2026-06-04       | NOK | https://autobuild.buildroot.org/results/936b9b4f3f2bcc6291c55cb80c90e8703b8b23d6 |     
  mips64el   | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/164da4fe581e3913f315b84b5a6a682b9793d3d8 |     
    arm      | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/fd999b41beba1112abe5085f13be634c89c12c89 |     
    arm      | raw2rgbpnm-f28b903ca63b4c22... | NOK | https://autobuild.buildroot.org/results/71dba07642435b89ce99be03ccb38106423d5300 |     
powerpc64le  |     s6-networking-2.7.0.4      | NOK | https://autobuild.buildroot.org/results/ab127b2a93beff34efad3ec90c5d3dc7d84439fc |     
   mips64    |         safeclib-3.9.1         | NOK | https://autobuild.buildroot.org/results/b2cbfdd08e00abd2eb09b4d24e6a7315e12e1789 |     
powerpc64le  |      sane-backends-1.4.0       | NOK | https://autobuild.buildroot.org/results/ab279897e1960d1f71582f947db3a60ef49d8d7e |     
    arm      | sunxi-cedarx-b8f52d913f7372... | NOK | https://autobuild.buildroot.org/results/f5abaf128e717a97967b28a51be16941e8eafa2f | ORPH
  mips64el   |         tpm2-tss-4.2.3         | NOK | https://autobuild.buildroot.org/results/16b27c6334ba829b7d650b0434db3f381006f850 | ORPH
   x86_64    | trinity-v1.9-82-g294c465226... | NOK | https://autobuild.buildroot.org/results/fcaa2bec4d4d47d3fa730f6330759c2ac97f29c7 | ORPH
  aarch64    |      uboot-tools-2026.07       | NOK | https://autobuild.buildroot.org/results/523f42943385172d4277f8ced31df7cd8ec0a6b5 | ORPH
powerpc64le  |      uboot-tools-2026.07       | NOK | https://autobuild.buildroot.org/results/7b4fab6b75acb230e0ab826b5b4643ac19588321 | ORPH
    arc      |         uclibc-1.0.60          | NOK | https://autobuild.buildroot.org/results/040e5024565b56d3c1372c9c2b3cb7d4a60b93d0 |     
microblazeel |            unknown             | NOK | https://autobuild.buildroot.org/results/7e55b7ef8a3de871cfeb7e8dd9461cb923e2e18e |     
loongarch64  |            unknown             | NOK | https://autobuild.buildroot.org/results/dc0cb1956ee750512ba74db6eb606124c6d76d77 |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/cfde6402b253863957fc5ad273170df8c1d186ba |     
   x86_64    |            unknown             | NOK | https://autobuild.buildroot.org/results/276b9140a6364e294ee0db55fe6b9379a58d09c5 |     
  aarch64    |            unknown             | NOK | https://autobuild.buildroot.org/results/c4be709154be597b4355e7c398ca2506d633f7f5 |     
  mips64el   |        valgrind-3.27.1         | NOK | https://autobuild.buildroot.org/results/9259228a90f2950db82df13036823b3fa55567ca | ORPH
  aarch64    |          xxhash-0.8.4          | NOK | https://autobuild.buildroot.org/results/b7405d76dd0a4f45dfcfb233ed7ce68d6ac0eaef | ORPH
    i686     |          xxhash-0.8.4          | NOK | https://autobuild.buildroot.org/results/df19f6a9ef6150042026d7e28fa2b0efd02c2e78 | ORPH
  mips64el   |           zfs-2.4.5            | NOK | https://autobuild.buildroot.org/results/8e156277e294c7040eca3fd657bd8a2adc163127 |     


Classification of failures by reason for 2026.11.x
--------------------------------------------------

                       unknown | 2 
                  delve-1.22.1 | 1 
firmware-utils-c42a3bc53da8... | 1 
            gdk-pixbuf-2.42.12 | 1 
libdill-32d0e8b733416208e04... | 1 
              llama-cpp-b10702 | 1 
               tcf-agent-1.8.0 | 1 


Detail of failures for 2026.11.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
   x86_64    |          delve-1.22.1          | NOK | https://autobuild.buildroot.org/results/f8a919c936538c97858449e2036c1111630e3521 |     
  aarch64    | firmware-utils-c42a3bc53da8... | NOK | https://autobuild.buildroot.org/results/03a196ca2d30f29abd185875661b7dd3895a3164 |     
   x86_64    |       gdk-pixbuf-2.42.12       | NOK | https://autobuild.buildroot.org/results/f0f73bf4feabf8ac09b829d106e36d8773dc1238 | ORPH
    i686     | libdill-32d0e8b733416208e04... | NOK | https://autobuild.buildroot.org/results/a2e52a4cc55ae35c23cf8fcd8a9dc203a8bbbca7 |     
   x86_64    |        llama-cpp-b10702        | NOK | https://autobuild.buildroot.org/results/584e2152536f0517a81ea1afcd1750e0f4a53d4d |     
    i686     |        tcf-agent-1.8.0         | NOK | https://autobuild.buildroot.org/results/945e8bcd42f005d98f86a6f3e8bf54d989907d92 |     
  mips64el   |            unknown             | NOK | https://autobuild.buildroot.org/results/f418637095e4f9ce274c0e0a8fefb0cbbf55f21c |     
    arm      |            unknown             | NOK | https://autobuild.buildroot.org/results/c758ddcd057ea2319c7f7678848d4f5911643141 |     


Classification of failures by reason for 2026.08.x
--------------------------------------------------

              host-rust-1.97.1 | 2 
             dahdi-linux-3.3.0 | 1 
      libabseil-cpp-20260107.1 | 1 
                  libnfs-6.0.2 | 1 
                  mupdf-1.23.9 | 1 
                  sysprof-49.0 | 1 
                       unknown | 1 


Detail of failures for 2026.08.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
  mips64el   |       dahdi-linux-3.3.0        | NOK | https://autobuild.buildroot.org/results/e3e4d18b5347cb6e0612a7a923d5f9676c93b7d6 | ORPH
   x86_64    |        host-rust-1.97.1        | NOK | https://autobuild.buildroot.org/results/4138d8e2f0601753321b77aeaba5c0fee72808e2 |     
   x86_64    |        host-rust-1.97.1        | NOK | https://autobuild.buildroot.org/results/b9628d99875045a43cc58a45c099b27ee559799c |     
    i686     |    libabseil-cpp-20260107.1    | NOK | https://autobuild.buildroot.org/results/d5d64a149d482e6c33e5d5e221bf25fc8b605e39 |     
  mips64el   |          libnfs-6.0.2          | NOK | https://autobuild.buildroot.org/results/6dfc53ba44cfbb54ff35d43ddd55f8d902fcd630 | ORPH
  mips64el   |          mupdf-1.23.9          | NOK | https://autobuild.buildroot.org/results/b69608365932a0fc77f4b1b52399a0af386872ad |     
    arm      |          sysprof-49.0          | NOK | https://autobuild.buildroot.org/results/38015987502ec691d77dcf979d2369aaec7c834d |     
    i686     |            unknown             | NOK | https://autobuild.buildroot.org/results/efe64077b74d39be575b1bbc05902f864c6bc032 |     


Classification of failures by reason for 2025.02.x
--------------------------------------------------

             fswebcam-20200725 | 1 
        host-python-lxml-5.3.0 | 1 
            host-skopeo-1.18.0 | 1 
              libsodium-1.0.22 | 1 
   libtorrent-rasterbar-1.2.19 | 1 
     linux-5.10.246-cip66-rt29 | 1 
                  mender-3.5.3 | 1 
   nxp-mwifiex-lf-6.6.52_2.2.0 | 1 
                openswan-3.0.0 | 1 
python-remi-2022.7.27-37-g1... | 1 
                  readline-8.2 | 1 
                systemd-256.17 | 1 
ulog-0389d243352255f6182326... | 1 
                       unknown | 1 


Detail of failures for 2025.02.x
--------------------------------

    arch     |             reason             | OK? |                                       url                                       | orph?
-------------+--------------------------------+-----+---------------------------------------------------------------------------------+-------
  mips64el   |       fswebcam-20200725        | NOK | https://autobuild.buildroot.org/results/6b2bdf69c6e8637ca131ea90afcecd57a56c347b |     
    i686     |     host-python-lxml-5.3.0     | NOK | https://autobuild.buildroot.org/results/7500151fc34e93478a0ff543aeab097183754280 |     
  aarch64    |       host-skopeo-1.18.0       | NOK | https://autobuild.buildroot.org/results/9540841ea7e9195eca81de5e7605bb00c3cb1dce |     
   arceb     |        libsodium-1.0.22        | NOK | https://autobuild.buildroot.org/results/f65c701725e503c92b5d51bbbe211a846841b72e |     
   x86_64    |  libtorrent-rasterbar-1.2.19   | NOK | https://autobuild.buildroot.org/results/a6acb5a29207b69dae6f363fea051ff35f6a2e63 |     
   x86_64    |   linux-5.10.246-cip66-rt29    | NOK | https://autobuild.buildroot.org/results/63256c9fcce66f867dfb4b44ba473a1df8ffcff2 | ORPH
  aarch64    |          mender-3.5.3          | NOK | https://autobuild.buildroot.org/results/f6014388e3949f40c690f74469cecd7ba3c853c1 |     
  mips64el   |  nxp-mwifiex-lf-6.6.52_2.2.0   | NOK | https://autobuild.buildroot.org/results/1b3fef0fb595557ac664cf4f87508ab56bd3cba1 |     
 microblaze  |         openswan-3.0.0         | NOK | https://autobuild.buildroot.org/results/1a94421e31dd995928cdfd045c7b370985b40b3c |     
    i686     | python-remi-2022.7.27-37-g1... | NOK | https://autobuild.buildroot.org/results/795b45d1205aab3f21ad78cbc086579cd7a1e743 |     
powerpc64le  |          readline-8.2          | NOK | https://autobuild.buildroot.org/results/b74d033b9a06d853f74fbc7e2081bbcf721a58f4 | ORPH
    arm      |         systemd-256.17         | NOK | https://autobuild.buildroot.org/results/efc24637affc703da5e986d6552217dd74904de8 |     
  aarch64    | ulog-0389d243352255f6182326... | NOK | https://autobuild.buildroot.org/results/1f77951792d061131aa1dcc68cb811cba96ac698 |     
microblazeel |            unknown             | NOK | https://autobuild.buildroot.org/results/a25829660e8f1aa7accd07fac90a769a8b29aa80 |     


Packages having a newer version
===============================

             name              | found by |        link to release-monitoring.org         |   version    |   upstream   | orph?
-------------------------------+----------+-----------------------------------------------+--------------+--------------+-------
                  aardvark-dns |  DISTRO  | https://release-monitoring.org/project/242641 | v1.17.1      | 2.1.0        | ORPH
                           ace |  DISTRO  | https://release-monitoring.org/project/242395 | 7.1.1        | 8.0.7        | ORPH
                      adsp-ldr |  DISTRO  | https://release-monitoring.org/project/388235 | 1.0.1        | 1.0.3        |     
            adwaita-icon-theme |  DISTRO  | https://release-monitoring.org/project/013117 | 3.37.2       | 51.0         |     
                       agentpp |  DISTRO  | https://release-monitoring.org/project/021316 | 4.7.2        | 5.0.2        |     
                        alfred |  DISTRO  | https://release-monitoring.org/project/241870 | 2022.1       | 2026.4       | ORPH
                 android-tools |  GUESS   | https://release-monitoring.org/project/226905 | 4.2.2+git... | 37.0.1       |     
                      apitrace |  DISTRO  | https://release-monitoring.org/project/006170 | 13.0         | 14.0         |     
                      apparmor |  DISTRO  | https://release-monitoring.org/project/094819 | 4.1.8        | 5.0.2        |     
                         argus |  DISTRO  | https://release-monitoring.org/project/000107 | 3.0.8.2      | 5.0.4        | ORPH
                         asn1c |  DISTRO  | https://release-monitoring.org/project/016926 | 0.9.28       | 0.9.29       |     
                        assimp |  DISTRO  | https://release-monitoring.org/project/006988 | 6.0.5        | 6.0.6        | ORPH
                  at-spi2-core |  DISTRO  | https://release-monitoring.org/project/007841 | 2.58.2       | 2.62.2       |     
                           atf |  DISTRO  | https://release-monitoring.org/project/021394 | 0.27.0       | 0.27.1       |     
                         atftp |  DISTRO  | https://release-monitoring.org/project/015219 | 0.8.0        | 0.8.1        |     
                         atkmm |  DISTRO  | https://release-monitoring.org/project/007962 | 2.36.3       | 2.36.4       |     
                     atkmm2_28 |  DISTRO  | https://release-monitoring.org/project/373360 | 2.28.4       | 2.28.5       |     
                         audit |  DISTRO  | https://release-monitoring.org/project/015225 | 3.1.5        | 4.2.2        | ORPH
                        augeas |  DISTRO  | https://release-monitoring.org/project/007017 | 1.14.1       | 1.15.0       | ORPH
              autoconf-archive |  DISTRO  | https://release-monitoring.org/project/000142 | 2024.10.16   | 2026.11.11   | ORPH
                        autofs |  DISTRO  | https://release-monitoring.org/project/000140 | 5.1.9        | 5.2.1        |     
                      automake |  DISTRO  | https://release-monitoring.org/project/000144 | 1.16.5       | 1.20         | ORPH
                  b43-fwcutter |  DISTRO  | https://release-monitoring.org/project/000152 | 019          | 021          |     
                          bash |  DISTRO  | https://release-monitoring.org/project/000166 | 5.2.37       | 5.3          | ORPH
               bash-completion |  DISTRO  | https://release-monitoring.org/project/005667 | 2.18.0       | 2.19.0       |     
                           bat |  DISTRO  | https://release-monitoring.org/project/241901 | 0.26.1       | 0.27.0       |     
                        batctl |  DISTRO  | https://release-monitoring.org/project/014740 | 2024.2       | 2026.4       |     
                    batman-adv |  DISTRO  | https://release-monitoring.org/project/019529 | 2025.4       | 2026.4       |     
                   bats-assert |  DISTRO  | https://release-monitoring.org/project/372274 | 2.2.0        | 2.2.4        |     
                     bats-core |  DISTRO  | https://release-monitoring.org/project/010587 | 1.13.0       | 1.14.0       |     
                  bcache-tools |  DISTRO  | https://release-monitoring.org/project/021397 | 1.0.8        | 1.1          | ORPH
                    berkeleydb |  GUESS   | https://release-monitoring.org/project/138386 | 5.3.28       | 18.1.21      | ORPH
                      binutils |  DISTRO  | https://release-monitoring.org/project/007981 | 2.46.1       | 2.47         |     
                          bird |  DISTRO  | https://release-monitoring.org/project/000192 | 2.20.1       | 3.4.1        |     
                       bitwise |  DISTRO  | https://release-monitoring.org/project/111150 | 0.50         | 0.70         |     
                        blake3 |  DISTRO  | https://release-monitoring.org/project/369414 | 1.8.3        | 1.8.9        |     
                    bluez-alsa |  DISTRO  | https://release-monitoring.org/project/021324 | 4.3.1        | 5.0.0        |     
                  bluez5_utils |  DISTRO  | https://release-monitoring.org/project/010029 | 5.87         | 5.88         |     
          bluez5_utils-headers |  DISTRO  | https://release-monitoring.org/project/010029 | 5.87         | 5.88         |     
                          bmon |  DISTRO  | https://release-monitoring.org/project/000209 | 4.0          | 5.0          | ORPH
                         boinc |  DISTRO  | https://release-monitoring.org/project/000211 | 8.2.11       | 8.2.15       |     
                         boost |  DISTRO  | https://release-monitoring.org/project/006845 | 1.83.0       | 1.93.0       |     
                         botan |  DISTRO  | https://release-monitoring.org/project/000214 | 3.11.1       | 3.14.1       | ORPH
                       bpftool |  DISTRO  | https://release-monitoring.org/project/328454 | v7.5.0       | 7.8.1        |     
                      bpftrace |  DISTRO  | https://release-monitoring.org/project/141354 | 0.27.0       | 0.27.1       |     
                        brltty |  DISTRO  | https://release-monitoring.org/project/000220 | 6.8          | 6.9.1        |     
                         broot |  DISTRO  | https://release-monitoring.org/project/141357 | 1.62.0       | 1.63.0       |     
                   btrfs-progs |  DISTRO  | https://release-monitoring.org/project/000227 | 6.10         | 7.3          | ORPH
                        bustle |  DISTRO  | https://release-monitoring.org/project/006428 | 0.8.0        | 0.14.0       | ORPH
                        c-icap |  DISTRO  | https://release-monitoring.org/project/021325 | 0.5.14       | 0.6.6        | ORPH
                   c-periphery |  DISTRO  | https://release-monitoring.org/project/021328 | 2.4.3        | 2.5.2        |     
               ca-certificates |  DISTRO  | https://release-monitoring.org/project/009026 | 20260816+... | 20261130     |     
                         cairo |  DISTRO  | https://release-monitoring.org/project/000247 | 1.18.4       | 1.18.6       |     
                       cairomm |  DISTRO  | https://release-monitoring.org/project/007959 | 1.16.2       | 1.18.1       |     
                   cairomm1_14 |  DISTRO  | https://release-monitoring.org/project/369459 | 1.14.5       | 1.14.6       |     
                    cannelloni |  DISTRO  | https://release-monitoring.org/project/021403 | 2.1.2        | 2.1.3        |     
                     cantarell |  DISTRO  | https://release-monitoring.org/project/010888 | 0.0.25       | 0.311        | ORPH
                     capnproto |  DISTRO  | https://release-monitoring.org/project/011515 | 0.10.4       | 1.6.1        |     
                        ccache |  DISTRO  | https://release-monitoring.org/project/000257 | 4.14.3       | 4.14.4       |     
                        cdrkit |  DISTRO  | https://release-monitoring.org/project/010520 | 1.1.11       | 1.1.11-5     |     
                        chawan |  DISTRO  | https://release-monitoring.org/project/392954 | 0.5.2        | 0.5.4        |     
                   checkpolicy |  DISTRO  | https://release-monitoring.org/project/001717 | 3.10         | 3.12         | ORPH
                       chicken |  DISTRO  | https://release-monitoring.org/project/000280 | 5.4.0        | 6.1.0        |     
                    cifs-utils |  DISTRO  | https://release-monitoring.org/project/000287 | 7.8          | 7.9          |     
                         cli11 |  DISTRO  | https://release-monitoring.org/project/020578 | 2.6.1        | 2.7.2        |     
                        clinfo |  DISTRO  | https://release-monitoring.org/project/010503 | 3.0.25.02.14 | 3.1.26.09.26 |     
                   cloudflared |  DISTRO  | https://release-monitoring.org/project/186920 | 2026.10.4    | 2026.12.0    |     
                        clpeak |  DISTRO  | https://release-monitoring.org/project/015180 | 1.1.5        | 3.1.1        |     
                         cmake |  DISTRO  | https://release-monitoring.org/project/000306 | 4.4.4        | 4.5.1        |     
                        cmocka |  DISTRO  | https://release-monitoring.org/project/011779 | 2.0.4        | 2.0.5        |     
                   cni-plugins |  DISTRO  | https://release-monitoring.org/project/096794 | 1.7.1        | 1.10.0       |     
                      collectd |  DISTRO  | https://release-monitoring.org/project/017702 | 5.12.0       | 6.1.11       | ORPH
                      collectl |  DISTRO  | https://release-monitoring.org/project/000330 | 4.3.20.1     | 4.3.20.3     |     
                 comix-cursors |  DISTRO  | https://release-monitoring.org/project/021882 | 0.9.1        | 0.10.1       | ORPH
                      composer |  DISTRO  | https://release-monitoring.org/project/009710 | 2.11.1       | 2.11.4       |     
                        conmon |  DISTRO  | https://release-monitoring.org/project/096793 | 2.1.8        | 2.2.1        |     
               conntrack-tools |  DISTRO  | https://release-monitoring.org/project/000338 | 1.4.8        | 1.4.9        | ORPH
                    containerd |  DISTRO  | https://release-monitoring.org/project/016460 | 2.3.7        | 2.4.3        |     
       containers-image-config |  DISTRO  | https://release-monitoring.org/project/378977 | v5.35.0      | 5.36.2       | ORPH
                      coremark |  DISTRO  | https://release-monitoring.org/project/141619 | 1.01         | 1.02         |     
                   cpp-httplib |  DISTRO  | https://release-monitoring.org/project/274636 | 0.48.0       | 0.70.0       |     
                          crun |  DISTRO  | https://release-monitoring.org/project/096792 | 1.24         | 1.31         |     
                          cups |  DISTRO  | https://release-monitoring.org/project/000380 | 2.4.20       | 2.4.21       |     
                  cups-filters |  DISTRO  | https://release-monitoring.org/project/005541 | 1.28.17      | 2.0.1        |     
                      cutelyst |  DISTRO  | https://release-monitoring.org/project/021335 | 3.5.0        | 5.1.0        |     
                          dado |  DISTRO  | https://release-monitoring.org/project/058442 | 1.8.3-1      | 2.2.0-1      |     
                   dahdi-linux |  DISTRO  | https://release-monitoring.org/project/021412 | 3.3.0        | 3.4.0        | ORPH
                   dahdi-tools |  DISTRO  | https://release-monitoring.org/project/010252 | 3.3.0        | 3.4.0        | ORPH
                          daq3 |  DISTRO  | https://release-monitoring.org/project/212345 | 3.0.27       | 3.0.29       |     
                        davici |  DISTRO  | https://release-monitoring.org/project/021340 | 1.4          | 1.7          | ORPH
                      dbus-cxx |  DISTRO  | https://release-monitoring.org/project/242464 | 2.5.2        | 2.6.2        |     
                   dbus-python |  DISTRO  | https://release-monitoring.org/project/000402 | 1.5.0        | 1.5.1        | ORPH
                         dc3dd |  DISTRO  | https://release-monitoring.org/project/015086 | 7.2.641      | 7.3.1        | ORPH
                   debianutils |  DISTRO  | https://release-monitoring.org/project/021341 | 4.11         | 5.24         | ORPH
                    dehydrated |  DISTRO  | https://release-monitoring.org/project/011312 | 0.7.1        | 0.7.2        |     
                         delve |  DISTRO  | https://release-monitoring.org/project/040149 | 1.22.1       | 1.27.2       |     
            desktop-file-utils |  DISTRO  | https://release-monitoring.org/project/000421 | 0.26         | 0.29         | ORPH
                        dhcpcd |  DISTRO  | https://release-monitoring.org/project/011429 | 10.5.2       | 10.5.3       |     
                      dhcpdump |  DISTRO  | https://release-monitoring.org/project/021415 | 1.9          | 2.02         | ORPH
                        dialog |  DISTRO  | https://release-monitoring.org/project/000431 | 1.3-20251001 | 1.3-20260721 | ORPH
                     ding-libs |  DISTRO  | https://release-monitoring.org/project/013710 | 0.6.2        | 0.7.0        |     
         distribution-registry |  DISTRO  | https://release-monitoring.org/project/378976 | v3.1.2       | 3.1.4        |     
                          dlib |  DISTRO  | https://release-monitoring.org/project/018600 | 19.24.9      | 20.1         |     
                    docker-cli |  DISTRO  | https://release-monitoring.org/project/021076 | 29.10.1      | 29.10.2      |     
             docker-cli-buildx |  DISTRO  | https://release-monitoring.org/project/325723 | 0.25.0       | 0.39.1       | ORPH
                docker-compose |  DISTRO  | https://release-monitoring.org/project/006185 | 5.8.0        | 5.8.1        |     
         docker-credential-gcr |  DISTRO  | https://release-monitoring.org/project/377457 | v2.2.2       | 2.2.3        |     
                 docker-engine |  DISTRO  | https://release-monitoring.org/project/000447 | 29.10.1      | 29.10.2      |     
                      dos2unix |  DISTRO  | https://release-monitoring.org/project/000453 | 7.5.7        | 7.5.8        |     
                       doxygen |  DISTRO  | https://release-monitoring.org/project/000457 | 1.16.1       | 1.18.0       | ORPH
                    drbd-utils |  DISTRO  | https://release-monitoring.org/project/389396 | 9.34.0       | 9.36.1       |     
                      drm-info |  DISTRO  | https://release-monitoring.org/project/299264 | 2.10.0       | 2.11.0       |     
                            dt |  DISTRO  | https://release-monitoring.org/project/021844 | 18.32        | 21.27        | ORPH
                           dtc |  DISTRO  | https://release-monitoring.org/project/016911 | 1.7.2        | 1.8.1        |     
                      dump1090 |  DISTRO  | https://release-monitoring.org/project/231403 | 10.2         | 11.1         |     
                          dust |  DISTRO  | https://release-monitoring.org/project/141344 | 1.2.3        | 1.2.8        | ORPH
                      earlyoom |  DISTRO  | https://release-monitoring.org/project/017392 | 1.7          | 1.9.0        |     
                      easy-rsa |  DISTRO  | https://release-monitoring.org/project/017770 | 3.1.7        | 3.2.7        |     
                        efivar |  DISTRO  | https://release-monitoring.org/project/000664 | 39           | 40           | ORPH
                      ejabberd |  DISTRO  | https://release-monitoring.org/project/000667 | 24.07        | 26.09.1      |     
                       elf2flt |  DISTRO  | https://release-monitoring.org/project/115314 | 2024.05      | 2026.11      | ORPH
                      elfutils |  DISTRO  | https://release-monitoring.org/project/005679 | 0.195        | 0.197        | ORPH
                       enchant |  DISTRO  | https://release-monitoring.org/project/006601 | 2.3.3        | 2.8.22       |     
                 enlightenment |  DISTRO  | https://release-monitoring.org/project/000698 | 0.25.4       | 0.28.0       |     
                        erlang |  DISTRO  | https://release-monitoring.org/project/000707 | 26.2.5.21    | 29.2         |     
                   erlang-eimp |  DISTRO  | https://release-monitoring.org/project/017060 | 1.0.23       | 1.0.27       |     
                  erlang-jiffy |  DISTRO  | https://release-monitoring.org/project/009323 | 2.0.2        | 2.1.0        |     
                   erlang-jose |  DISTRO  | https://release-monitoring.org/project/016913 | 1.11.10      | 1.11.13      |     
                erlang-p1-acme |  DISTRO  | https://release-monitoring.org/project/045375 | 1.0.23       | 1.0.31       |     
           erlang-p1-cache-tab |  DISTRO  | https://release-monitoring.org/project/008757 | 1.0.31       | 1.0.34       |     
              erlang-p1-mqtree |  DISTRO  | https://release-monitoring.org/project/020220 | 1.0.17       | 1.0.20       |     
              erlang-p1-oauth2 |  DISTRO  | https://release-monitoring.org/project/009302 | 0.6.14       | 1.0.15       |     
                 erlang-p1-sip |  DISTRO  | https://release-monitoring.org/project/010576 | 1.0.54       | 1.0.61       |     
          erlang-p1-stringprep |  DISTRO  | https://release-monitoring.org/project/009222 | 1.0.30       | 1.0.34       |     
                 erlang-p1-tls |  DISTRO  | https://release-monitoring.org/project/010455 | 1.1.21       | 1.1.26       |     
               erlang-p1-utils |  DISTRO  | https://release-monitoring.org/project/008643 | 1.0.26       | 1.0.29       |     
               erlang-p1-yconf |  DISTRO  | https://release-monitoring.org/project/045378 | 1.0.16       | 1.0.23       |     
                erlang-p1-zlib |  DISTRO  | https://release-monitoring.org/project/009283 | 1.0.13       | 1.0.16       |     
                   erofs-utils |  DISTRO  | https://release-monitoring.org/project/063188 | 1.8.10       | 1.9.4        |     
                      espflash |  DISTRO  | https://release-monitoring.org/project/373490 | 4.6.0        | 4.7.0        |     
                      execline |  DISTRO  | https://release-monitoring.org/project/005482 | 2.9.6.1      | 2.10.0.0     |     
                        exempi |  DISTRO  | https://release-monitoring.org/project/000767 | 2.6.3        | 2.6.6        |     
                    exfatprogs |  DISTRO  | https://release-monitoring.org/project/094441 | 1.2.9        | 1.4.5        |     
                           eza |  DISTRO  | https://release-monitoring.org/project/369474 | 0.23.3       | 0.23.5       |     
                    f2fs-tools |  DISTRO  | https://release-monitoring.org/project/014689 | 1.16.0       | 1.17.0       |     
                         faad2 |  DISTRO  | https://release-monitoring.org/project/013755 | 2.11.2       | 2.11.4       |     
                      fakeroot |  DISTRO  | https://release-monitoring.org/project/012048 | 1.37.2       | 2.1.4        | ORPH
                      faketime |  DISTRO  | https://release-monitoring.org/project/021348 | 0.9.12       | 0.9.14       | ORPH
                        fbterm |  DISTRO  | https://release-monitoring.org/project/008331 | 1.7.0        | 1.8          | ORPH
                          fcft |  DISTRO  | https://release-monitoring.org/project/143240 | 3.3.2        | 3.3.3        | ORPH
                            fd |  DISTRO  | https://release-monitoring.org/project/373722 | 10.3.0       | 10.5.2       |     
                       fdk-aac |  DISTRO  | https://release-monitoring.org/project/016208 | 2.0.3        | 3.0.0        |     
                   fftw-double |  DISTRO  | https://release-monitoring.org/project/000803 | 3.3.10       | 3.3.11       | ORPH
              fftw-long-double |  DISTRO  | https://release-monitoring.org/project/000803 | 3.3.10       | 3.3.11       | ORPH
                     fftw-quad |  DISTRO  | https://release-monitoring.org/project/000803 | 3.3.10       | 3.3.11       | ORPH
                   fftw-single |  DISTRO  | https://release-monitoring.org/project/000803 | 3.3.10       | 3.3.11       | ORPH
                          ficl |  DISTRO  | https://release-monitoring.org/project/021430 | 3.065        | 3065         |     
                     findutils |  DISTRO  | https://release-monitoring.org/project/000812 | 4.10.0       | 4.11.0       | ORPH
                           fio |  DISTRO  | https://release-monitoring.org/project/000806 | 3.42         | 3.43         |     
                  firmware-imx |  GUESS   | https://release-monitoring.org/project/390526 | 8.30         | 8.31         |     
                       flannel |  DISTRO  | https://release-monitoring.org/project/007421 | 0.26.0       | 0.28.11      |     
                    flare-game |  DISTRO  | https://release-monitoring.org/project/021434 | 1.14         | 1.15         |     
                      flashrom |  DISTRO  | https://release-monitoring.org/project/010202 | 1.7.0        | 1.8.0        |     
                        flatcc |  DISTRO  | https://release-monitoring.org/project/021350 | 0.6.1        | 0.6.4        |     
                          flex |  DISTRO  | https://release-monitoring.org/project/000819 | 2.6.4        | 2.7.20       | ORPH
                          fltk |  DISTRO  | https://release-monitoring.org/project/000823 | 1.3.7        | 1.4.5        | ORPH
                    fluent-bit |  DISTRO  | https://release-monitoring.org/project/267335 | 5.1.2        | 5.2.1        |     
                    fluidsynth |  DISTRO  | https://release-monitoring.org/project/010437 | 2.5.7        | 2.6.4        |     
                       fmtools |  DISTRO  | https://release-monitoring.org/project/021435 | 2.0.7        | 2.0.8        | ORPH
                    fontconfig |  DISTRO  | https://release-monitoring.org/project/000827 | 2.17.1       | 2.18.4       | ORPH
                         fping |  DISTRO  | https://release-monitoring.org/project/000834 | 5.4          | 5.6          |     
                      freeipmi |  DISTRO  | https://release-monitoring.org/project/000848 | 1.6.18       | 1.6.20       |     
             freeradius-server |  DISTRO  | https://release-monitoring.org/project/000853 | 3.2.10       | 3.2.11       |     
                       freerdp |  DISTRO  | https://release-monitoring.org/project/010442 | 2.11.8       | 3.34.2       | ORPH
                      freetype |  DISTRO  | https://release-monitoring.org/project/000854 | 2.14.3       | 2.15.0       |     
                         ftxui |  DISTRO  | https://release-monitoring.org/project/373193 | 6.1.9        | 7.0.3        |     
                fuse-overlayfs |  DISTRO  | https://release-monitoring.org/project/101220 | 1.13         | 1.18         |     
                          fwup |  DISTRO  | https://release-monitoring.org/project/021438 | 1.9.1        | 1.17.2       |     
                         fwupd |  DISTRO  | https://release-monitoring.org/project/005833 | 2.0.4        | 2.1.10       |     
                     fwupd-efi |  DISTRO  | https://release-monitoring.org/project/326081 | 1.8          | 1.9          |     
                          gawk |  DISTRO  | https://release-monitoring.org/project/000868 | 5.4.1        | 5.4.2        | ORPH
                           gcr |  DISTRO  | https://release-monitoring.org/project/011801 | 4.4.0.1      | 4.4.1        | ORPH
                          gdal |  DISTRO  | https://release-monitoring.org/project/000881 | 3.11.4       | 3.13.4       |     
                    gdk-pixbuf |  DISTRO  | https://release-monitoring.org/project/009533 | 2.42.12      | 2.44.8       | ORPH
                     genext2fs |  DISTRO  | https://release-monitoring.org/project/021440 | 1.6.2        | 1.6.3        |     
                     gengetopt |  DISTRO  | https://release-monitoring.org/project/000892 | 2.23         | 2.23.1       |     
                        gensio |  DISTRO  | https://release-monitoring.org/project/067634 | 3.0.4        | 3.0.5        |     
                   gettext-gnu |  DISTRO  | https://release-monitoring.org/project/000898 | 0.22.4       | 1.0          | ORPH
                        gflags |  DISTRO  | https://release-monitoring.org/project/008735 | 2.2.2        | 2.3.1        |     
                   ghostscript |  DISTRO  | https://release-monitoring.org/project/001157 | 10.08.0      | 10.08.1      |     
                           git |  DISTRO  | https://release-monitoring.org/project/005350 | 2.54.0       | 2.56.1       |     
                     git-crypt |  DISTRO  | https://release-monitoring.org/project/017093 | 0.7.0        | 0.8.0        | ORPH
                 gitlab-runner |  DISTRO  | https://release-monitoring.org/project/011337 | 15.5.0       | 19.6.2       |     
               glib-networking |  DISTRO  | https://release-monitoring.org/project/021353 | 2.76.0       | 2.90.1       | ORPH
                           glm |  DISTRO  | https://release-monitoring.org/project/001181 | 1.0.1        | 1.0.3        | ORPH
                          glog |  DISTRO  | https://release-monitoring.org/project/008732 | 0.7.0        | 0.7.1        |     
            gmrender-resurrect |  DISTRO  | https://release-monitoring.org/project/021445 | 0.3          | 0.3.1        |     
                        gnupg2 |  DISTRO  | https://release-monitoring.org/project/001215 | 2.5.24       | 2.5.25       |     
                       gnuplot |  DISTRO  | https://release-monitoring.org/project/001216 | 6.0.4        | 6.0.6        |     
                     gocryptfs |  DISTRO  | https://release-monitoring.org/project/021085 | 2.3.2        | 2.7.0        |     
                          gpsd |  DISTRO  | https://release-monitoring.org/project/006846 | 3.27.5       | 3.28         |     
                       granite |  DISTRO  | https://release-monitoring.org/project/005410 | 6.2.0        | 7.9.0        | ORPH
                graphicsmagick |  DISTRO  | https://release-monitoring.org/project/001248 | 1.3.46       | 1.3.50       |     
                          grpc |  DISTRO  | https://release-monitoring.org/project/019117 | 1.84.1       | 1.86.0       |     
     gsettings-desktop-schemas |  DISTRO  | https://release-monitoring.org/project/013139 | 45.0         | 51.0         |     
                           gsl |  DISTRO  | https://release-monitoring.org/project/001267 | 2.8          | 2.9          | ORPH
                         gssdp |  DISTRO  | https://release-monitoring.org/project/001262 | 1.6.4        | 1.6.6        |     
                 gst1-devtools |  DISTRO  | https://release-monitoring.org/project/021856 | 1.28.9       | 1.28.10      | ORPH
                      gst1-imx |  DISTRO  | https://release-monitoring.org/project/021846 | 0.13.1       | 2.2.0        |     
                gst1-interpipe |  DISTRO  | https://release-monitoring.org/project/021847 | v1.1.8       | 1.1.10       | ORPH
                    gst1-libav |  DISTRO  | https://release-monitoring.org/project/021848 | 1.28.9       | 1.28.10      | ORPH
              gst1-plugins-bad |  DISTRO  | https://release-monitoring.org/project/021849 | 1.28.9       | 1.28.10      | ORPH
             gst1-plugins-base |  DISTRO  | https://release-monitoring.org/project/021850 | 1.28.9       | 1.28.10      | ORPH
             gst1-plugins-good |  DISTRO  | https://release-monitoring.org/project/021852 | 1.28.9       | 1.28.10      | ORPH
             gst1-plugins-ugly |  DISTRO  | https://release-monitoring.org/project/015187 | 1.28.9       | 1.28.10      | ORPH
                   gst1-python |  DISTRO  | https://release-monitoring.org/project/003881 | 1.28.9       | 1.28.10      | ORPH
              gst1-rtsp-server |  DISTRO  | https://release-monitoring.org/project/021853 | 1.28.9       | 1.28.10      | ORPH
                    gst1-shark |  DISTRO  | https://release-monitoring.org/project/021854 | v0.8.1       | 0.9.1        |     
                          gstd |  DISTRO  | https://release-monitoring.org/project/235022 | 0.15.2       | 0.16.0       | ORPH
                    gstreamer1 |  DISTRO  | https://release-monitoring.org/project/001263 | 1.28.9       | 1.28.10      | ORPH
   gstreamer1-editing-services |  DISTRO  | https://release-monitoring.org/project/230920 | 1.28.9       | 1.28.10      | ORPH
                        gtkmm3 |  DISTRO  | https://release-monitoring.org/project/311572 | 3.24.10      | 3.24.11      |     
                 gtksourceview |  DISTRO  | https://release-monitoring.org/project/007724 | 5.18.0       | 5.22.0       |     
                         guile |  DISTRO  | https://release-monitoring.org/project/001277 | 3.0.11       | 3.0.12       |     
                  gumbo-parser |  DISTRO  | https://release-monitoring.org/project/214990 | 0.13.2       | 0.14.1       |     
                         gupnp |  DISTRO  | https://release-monitoring.org/project/001281 | 1.6.9        | 1.6.10       |     
                      gupnp-av |  DISTRO  | https://release-monitoring.org/project/001282 | 0.14.4       | 0.14.5       |     
                   gupnp-tools |  DISTRO  | https://release-monitoring.org/project/001284 | 0.12.2       | 0.12.4       |     
                    gutenprint |  DISTRO  | https://release-monitoring.org/project/001285 | 5.2.14       | 5.3.5        | ORPH
                          gvfs |  DISTRO  | https://release-monitoring.org/project/005496 | 1.57.2       | 1.62.0       | ORPH
                       haproxy |  DISTRO  | https://release-monitoring.org/project/001298 | 3.4.9        | 3.5.0        |     
                          hare |  DISTRO  | https://release-monitoring.org/project/371252 | 0.26.0.1     | 0.26.3       |     
                       hare-ev |  DISTRO  | https://release-monitoring.org/project/392533 | 0.26.0.0     | 0.26.3.0     |     
                      hare-xml |  DISTRO  | https://release-monitoring.org/project/392534 | 0.25.2.0     | 0.26.3.0     |     
                         harec |  DISTRO  | https://release-monitoring.org/project/371256 | 0.26.0       | 0.26.3       |     
                       haveged |  DISTRO  | https://release-monitoring.org/project/011695 | 1.9.21       | 1.9.27       |     
                        hidapi |  DISTRO  | https://release-monitoring.org/project/005594 | 0.15.0       | 0.16.0       | ORPH
                       highway |  DISTRO  | https://release-monitoring.org/project/205809 | 1.3.0        | 1.4.0        |     
                       hiredis |  DISTRO  | https://release-monitoring.org/project/001318 | 1.3.0        | 1.5.1        |     
                         hplip |  DISTRO  | https://release-monitoring.org/project/001327 | 3.17.10      | 3.26.10      | ORPH
                      httpdate |  GUESS   | https://release-monitoring.org/project/138170 | 1.0.2        | 1.0.3        |     
                        hwdata |  DISTRO  | https://release-monitoring.org/project/005387 | 0.412        | 0.414        | ORPH
                         hwloc |  DISTRO  | https://release-monitoring.org/project/013501 | 2.12.2       | 2.16.0       |     
                          i2pd |  DISTRO  | https://release-monitoring.org/project/021355 | 2.61.0       | 3.0.0.1      |     
                           icu |  DISTRO  | https://release-monitoring.org/project/016134 | 78.2         | 79.1         | ORPH
                      ifupdown |  DISTRO  | https://release-monitoring.org/project/021673 | 0.8.44       | 0.8.45+nmu1  | ORPH
                  igh-ethercat |  DISTRO  | https://release-monitoring.org/project/021674 | 1.6.13       | 1.6.14       |     
                 ima-evm-utils |  DISTRO  | https://release-monitoring.org/project/019247 | 1.6.2        | 1.7          |     
                   imagemagick |  DISTRO  | https://release-monitoring.org/project/001372 | 7.1.2-36     | 7.1.2-38     |     
                        imlib2 |  DISTRO  | https://release-monitoring.org/project/021676 | 1.12.7       | 1.13.0       |     
                 inotify-tools |  DISTRO  | https://release-monitoring.org/project/008864 | 3.20.2.2     | 4.26.291     | ORPH
                        iodine |  DISTRO  | https://release-monitoring.org/project/001386 | 0.8.0        | 0.9.1        | ORPH
                        ipcalc |  DISTRO  | https://release-monitoring.org/project/007555 | 1.0.3        | 1.2.1        | ORPH
                         iperf |  DISTRO  | https://release-monitoring.org/project/001388 | 2.2.1        | 2.2.2        | ORPH
                        iperf3 |  DISTRO  | https://release-monitoring.org/project/001389 | 3.22         | 3.22.1       | ORPH
                      ipmiutil |  DISTRO  | https://release-monitoring.org/project/001391 | 3.1.9        | 3.2.3        | ORPH
                           isl |  DISTRO  | https://release-monitoring.org/project/013286 | 0.27         | 0.28         | ORPH
                         janet |  DISTRO  | https://release-monitoring.org/project/155612 | 1.42.1       | 1.43.1       |     
                 janus-gateway |  DISTRO  | https://release-monitoring.org/project/015715 | 1.4.1        | 1.4.5        |     
                      jemalloc |  DISTRO  | https://release-monitoring.org/project/001441 | 5.3.1        | 5.4.0        |     
         jitterentropy-library |  DISTRO  | https://release-monitoring.org/project/029701 | 3.6.3        | 3.7.0        | ORPH
                           joe |  DISTRO  | https://release-monitoring.org/project/001467 | 4.6          | 4.8          | ORPH
                       jwt-cpp |  DISTRO  | https://release-monitoring.org/project/388041 | 0.7.2        | 0.7.3        |     
                    keepalived |  DISTRO  | https://release-monitoring.org/project/001504 | 2.2.8        | 2.4.3        |     
       kf5-extra-cmake-modules |  DISTRO  | https://release-monitoring.org/project/008762 | 5.116.0      | 6.33.0       |     
               kf5-kcoreaddons |  DISTRO  | https://release-monitoring.org/project/008762 | 5.116.0      | 6.33.0       |     
           kf5-modemmanager-qt |  DISTRO  | https://release-monitoring.org/project/008762 | 5.116.0      | 6.33.0       |     
         kf5-networkmanager-qt |  DISTRO  | https://release-monitoring.org/project/008762 | 5.116.0      | 6.33.0       |     
                  kompexsqlite |  DISTRO  | https://release-monitoring.org/project/021462 | 1.12.15      | 1.13.15      | ORPH
                   ksmbd-tools |  DISTRO  | https://release-monitoring.org/project/241856 | 3.5.2        | 3.5.7        |     
                       kvazaar |  DISTRO  | https://release-monitoring.org/project/012418 | 2.2.0        | 2.3.2        |     
                          kyua |  DISTRO  | https://release-monitoring.org/project/016901 | 0.13         | 0.15.2       | ORPH
                          lame |  DISTRO  | https://release-monitoring.org/project/012523 | 3.100        | 4.1          |     
                           lft |  DISTRO  | https://release-monitoring.org/project/021863 | 3.91         | 4.03         | ORPH
                   libapparmor |  DISTRO  | https://release-monitoring.org/project/094819 | 4.1.8        | 5.0.2        |     
                        libbpf |  DISTRO  | https://release-monitoring.org/project/141355 | 1.6.2        | 1.8.0        |     
                libcamera-apps |  DISTRO  | https://release-monitoring.org/project/328456 | 1.14.0       | 1.15.0       |     
                     libcap-ng |  DISTRO  | https://release-monitoring.org/project/001570 | 0.9.6        | 1.0          |     
                 libcppconnman |  DISTRO  | https://release-monitoring.org/project/392519 | 2.0.0        | 2.1.0        |     
                        libcue |  DISTRO  | https://release-monitoring.org/project/001585 | 2.3.0        | 2.4.4        |     
                    libdeflate |  DISTRO  | https://release-monitoring.org/project/242778 | 1.26         | 1.27         |     
                        libdex |  DISTRO  | https://release-monitoring.org/project/328356 | 1.0.0        | 1.2.1        |     
                       libdnet |  DISTRO  | https://release-monitoring.org/project/006308 | 1.18.0       | 1.18.3       | ORPH
                       libebml |  DISTRO  | https://release-monitoring.org/project/007879 | 1.4.5        | 1.4.7        |     
                      libecoli |  DISTRO  | https://release-monitoring.org/project/375859 | 0.11.3       | 0.11.9       |     
                      libevdev |  DISTRO  | https://release-monitoring.org/project/020540 | 1.13.5       | 1.14.0       |     
                   libfastjson |  DISTRO  | https://release-monitoring.org/project/012043 | 0.99.9.1     | 1.2609.0     |     
                         libfm |  DISTRO  | https://release-monitoring.org/project/008794 | 1.3.2        | 1.4.1        | ORPH
                   libfm-extra |  DISTRO  | https://release-monitoring.org/project/008794 | 1.3.2        | 1.4.1        | ORPH
                       libgeos |  DISTRO  | https://release-monitoring.org/project/013493 | 3.15.0       | 3.15.1       |     
                       libglfw |  DISTRO  | https://release-monitoring.org/project/001180 | 3.4          | 3.5.1        | ORPH
                  libgpg-error |  DISTRO  | https://release-monitoring.org/project/001628 | 1.61         | 1.62         | ORPH
                      libgpgme |  DISTRO  | https://release-monitoring.org/project/001239 | 1.24.3       | 2.3.1        | ORPH
                      libgpiod |  GUESS   | https://release-monitoring.org/project/020640 | 1.6.5        | 2.3.2        | ORPH
                        libgsm |  DISTRO  | https://release-monitoring.org/project/012587 | 1.0.23       | 1.0.24       | ORPH
                       libgtk3 |  DISTRO  | https://release-monitoring.org/project/311549 | 3.24.51      | 3.24.52      |     
                       libgtk4 |  DISTRO  | https://release-monitoring.org/project/013942 | 4.24.1       | 4.24.2       | ORPH
                        libhtp |  DISTRO  | https://release-monitoring.org/project/001632 | 0.5.51       | 0.5.53       |     
                      libiconv |  DISTRO  | https://release-monitoring.org/project/010656 | 1.19         | 1.19.1       | ORPH
                        libidn |  DISTRO  | https://release-monitoring.org/project/001639 | 1.43         | 1.44         |     
                   libiec61850 |  DISTRO  | https://release-monitoring.org/project/141617 | 1.6.1        | 1.6.2.1      |     
                        libiio |  DISTRO  | https://release-monitoring.org/project/015689 | 0.26         | 1.0.0        |     
                  libimxvpuapi |  DISTRO  | https://release-monitoring.org/project/021479 | 0.10.3       | 2.3.0        |     
                      libinput |  DISTRO  | https://release-monitoring.org/project/005781 | 1.31.3       | 1.32.0       | ORPH
                      libiscsi |  DISTRO  | https://release-monitoring.org/project/010862 | 1.20.0       | 1.20.3       | ORPH
                       libjcat |  DISTRO  | https://release-monitoring.org/project/229583 | 0.2.3        | 0.2.6        |     
                        libjxl |  DISTRO  | https://release-monitoring.org/project/232764 | 0.11.2       | 0.13.0       |     
                         libks |  DISTRO  | https://release-monitoring.org/project/241898 | 2.0.11       | 2.1.0        | ORPH
                       libksba |  DISTRO  | https://release-monitoring.org/project/001649 | 1.8.1        | 1.9.2        | ORPH
                     liblinear |  DISTRO  | https://release-monitoring.org/project/021363 | 2.49         | 250          |     
                    liblogging |  DISTRO  | https://release-monitoring.org/project/001654 | 1.0.6        | 1.0.8        | ORPH
                        libmad |  DISTRO  | https://release-monitoring.org/project/021487 | 0.15.1b      | 0.16.5       | ORPH
                   libmatroska |  DISTRO  | https://release-monitoring.org/project/001657 | 1.7.1        | 1.7.2        |     
                  libmaxminddb |  DISTRO  | https://release-monitoring.org/project/007470 | 1.10.0       | 1.14.1       |     
                         libmd |  DISTRO  | https://release-monitoring.org/project/015525 | 1.1.0        | 1.3.0        |     
                       libmdbx |  DISTRO  | https://release-monitoring.org/project/141559 | 0.13.12      | 0.14.4       |     
                  libmemcached |  DISTRO  | https://release-monitoring.org/project/005412 | 1.1.4        | 1.2.0        | ORPH
                  libminiupnpc |  DISTRO  | https://release-monitoring.org/project/001986 | 2.3.3        | 2.3.5        |     
                     libmodbus |  DISTRO  | https://release-monitoring.org/project/009728 | 3.1.12       | 3.2.0        |     
                  libmpdclient |  DISTRO  | https://release-monitoring.org/project/021364 | 2.23         | 2.28         |     
                   libnetconf2 |  DISTRO  | https://release-monitoring.org/project/031639 | 3.7.10       | 4.6.4        |     
        libnetfilter_conntrack |  DISTRO  | https://release-monitoring.org/project/001675 | 1.0.9        | 1.1.1        |     
                        libnfs |  DISTRO  | https://release-monitoring.org/project/007325 | 7.0.1        | 8.1.0        | ORPH
                     libnpupnp |  DISTRO  | https://release-monitoring.org/project/075209 | 6.3.0        | 6.3.3        |     
                        libodb |  DISTRO  | https://release-monitoring.org/project/001687 | 2.4.0        | 2.6.0        | ORPH
                  libodb-boost |  DISTRO  | https://release-monitoring.org/project/001688 | 2.4.0        | 2.6.0        |     
                  libodb-mysql |  DISTRO  | https://release-monitoring.org/project/001689 | 2.4.0        | 2.6.0        |     
                  libodb-pgsql |  DISTRO  | https://release-monitoring.org/project/001690 | 2.4.0        | 2.6.0        | ORPH
                    libopenmpt |  DISTRO  | https://release-monitoring.org/project/141468 | 0.7.13       | 0.8.10       |     
                    libopenssl |  DISTRO  | https://release-monitoring.org/project/002566 | 3.5.10       | 4.1.1        |     
                      libosip2 |  DISTRO  | https://release-monitoring.org/project/015135 | 5.3.1        | 5.3.2        |     
                     libostree |  DISTRO  | https://release-monitoring.org/project/010899 | 2023.8       | 2026.7       |     
                       libpeas |  DISTRO  | https://release-monitoring.org/project/006871 | 1.32.0       | 2.2.1        | ORPH
                       libpfm4 |  DISTRO  | https://release-monitoring.org/project/021491 | 4.13.0       | 4.14.1       |     
                      libpjsip |  DISTRO  | https://release-monitoring.org/project/015701 | 2.17         | 2.18         |     
                      libplist |  DISTRO  | https://release-monitoring.org/project/011675 | 2.7.0        | 2.8.1        | ORPH
                       libpqxx |  DISTRO  | https://release-monitoring.org/project/021367 | 7.10.7       | 8.0.2        |     
                        libpri |  DISTRO  | https://release-monitoring.org/project/011042 | 1.6.0        | 1.6.1        | ORPH
                         libqb |  DISTRO  | https://release-monitoring.org/project/009399 | 2.0.8        | 2.0.10       |     
                        libraw |  DISTRO  | https://release-monitoring.org/project/001709 | 0.21.4       | 0.22.3       |     
                       librelp |  DISTRO  | https://release-monitoring.org/project/001713 | 1.11.0       | 2.0.0        |     
                      libressl |  DISTRO  | https://release-monitoring.org/project/012102 | 4.3.4        | 4.4.1        | ORPH
                       librsvg |  DISTRO  | https://release-monitoring.org/project/005420 | 2.50.9       | 2.63.4       |     
                       librtas |  DISTRO  | https://release-monitoring.org/project/010717 | 2.0.5        | 2.0.7        | ORPH
                    libseccomp |  DISTRO  | https://release-monitoring.org/project/013823 | 2.6.1        | 2.6.2        | ORPH
                     libsecret |  DISTRO  | https://release-monitoring.org/project/013150 | 0.20.5       | 0.21.8.2     | ORPH
                    libselinux |  DISTRO  | https://release-monitoring.org/project/001717 | 3.10         | 3.12         |     
                   libsemanage |  DISTRO  | https://release-monitoring.org/project/001717 | 3.10         | 3.12         |     
                      libsepol |  DISTRO  | https://release-monitoring.org/project/001717 | 3.10         | 3.12         |     
                     libserial |  DISTRO  | https://release-monitoring.org/project/021368 | 1.0.0        | 1.1.1        |     
                       libsigc |  DISTRO  | https://release-monitoring.org/project/007961 | 3.4.0        | 3.8.1        |     
                      libsigc2 |  DISTRO  | https://release-monitoring.org/project/311642 | 2.12.1       | 2.12.2       |     
                    libsigsegv |  DISTRO  | https://release-monitoring.org/project/001722 | 2.14         | 2.16         |     
                       libsolv |  DISTRO  | https://release-monitoring.org/project/007908 | 0.7.35       | 0.7.41       |     
                      libsoup3 |  DISTRO  | https://release-monitoring.org/project/011483 | 3.7.3        | 3.8.2        |     
               libspatialindex |  DISTRO  | https://release-monitoring.org/project/004864 | 1.9.3        | 2.1.0        |     
                       libspdm |  DISTRO  | https://release-monitoring.org/project/369161 | 3.8.2        | 4.0.0        |     
                        libssh |  DISTRO  | https://release-monitoring.org/project/001729 | 0.12.1       | 0.12.2       | ORPH
                     libtalloc |  DISTRO  | https://release-monitoring.org/project/001733 | 2.4.4        | 2.5.0        |     
                       libtool |  DISTRO  | https://release-monitoring.org/project/001741 | 2.5.4        | 2.6.2        | ORPH
                    libtorrent |  DISTRO  | https://release-monitoring.org/project/001742 | 0.15.3       | 0.16.29      | ORPH
          libtorrent-rasterbar |  GUESS   | https://release-monitoring.org/project/004166 | 2.1.1        | 2.1.3        |     
                       libtpms |  GUESS   | https://release-monitoring.org/project/116460 | 0.10.2       | 0.10.3       |     
                   libubootenv |  DISTRO  | https://release-monitoring.org/project/020618 | 0.3.7        | 0.3.8        |     
                        libucl |  DISTRO  | https://release-monitoring.org/project/021371 | 0.8.2        | 0.10.0       |     
                   libucontext |  DISTRO  | https://release-monitoring.org/project/017085 | 1.3.3        | 1.5.2        |     
                       libupnp |  DISTRO  | https://release-monitoring.org/project/021315 | 1.14.25      | 22.4.1       |     
                      libupnpp |  DISTRO  | https://release-monitoring.org/project/015849 | 1.0.3        | 1.0.5        | ORPH
                       liburcu |  DISTRO  | https://release-monitoring.org/project/007134 | 0.15.6       | 0.15.7       |     
                      liburing |  DISTRO  | https://release-monitoring.org/project/230185 | 2.12         | 2.15         |     
                       libvips |  DISTRO  | https://release-monitoring.org/project/005097 | 8.18.0       | 8.19.0       |     
                       libvirt |  DISTRO  | https://release-monitoring.org/project/013830 | 7.10.0       | 12.10.0      |     
                        libvpx |  DISTRO  | https://release-monitoring.org/project/011083 | 1.16.0       | 1.17.0       |     
                  libxkbcommon |  DISTRO  | https://release-monitoring.org/project/001780 | 1.9.2        | 1.13.3       |     
            libxml-parser-perl |  DISTRO  | https://release-monitoring.org/project/003531 | 2.47         | 2.61         |     
                       libxmlb |  GUESS   | https://release-monitoring.org/project/179028 | 0.3.29       | 0.3.30       |     
                      libxmlpp |  DISTRO  | https://release-monitoring.org/project/011129 | 5.2.0        | 5.6.1        | ORPH
                       libyaml |  DISTRO  | https://release-monitoring.org/project/001800 | 0.2.5        | 0.2.7        | ORPH
                       libyang |  DISTRO  | https://release-monitoring.org/project/018554 | 3.13.6       | 6.4.13       |     
                   libyang-cpp |  DISTRO  | https://release-monitoring.org/project/388240 | 4            | 12           |     
                    libzenoh-c |  DISTRO  | https://release-monitoring.org/project/372354 | 1.2.1        | 1.10.2       |     
                 libzenoh-pico |  DISTRO  | https://release-monitoring.org/project/369957 | 1.2.1        | 1.10.2       |     
                        libzip |  DISTRO  | https://release-monitoring.org/project/010649 | 1.11.4       | 1.12.1       | ORPH
                          lilv |  DISTRO  | https://release-monitoring.org/project/001818 | 0.24.12      | 0.28.0       |     
                    liquid-dsp |  DISTRO  | https://release-monitoring.org/project/014535 | 1.6.0        | 1.8.4        |     
                       live555 |  DISTRO  | https://release-monitoring.org/project/012414 | 2025.10.13   | 2026.12.08   | ORPH
                  lksctp-tools |  DISTRO  | https://release-monitoring.org/project/021497 | 1.0.19       | 1.0.21       | ORPH
                         lldpd |  DISTRO  | https://release-monitoring.org/project/014019 | 1.0.22       | 1.0.23       | ORPH
                          lmdb |  DISTRO  | https://release-monitoring.org/project/006974 | 0.9.35       | 1.0.4        | ORPH
                lockfile-progs |  DISTRO  | https://release-monitoring.org/project/010135 | 0.1.19       | 0.2.0        | ORPH
                     log4cplus |  DISTRO  | https://release-monitoring.org/project/001835 | 2.1.0        | 2.2.0.1      | ORPH
                       log4cpp |  DISTRO  | https://release-monitoring.org/project/021499 | 1.1.4        | 1.1.6        |     
                       log4cxx |  DISTRO  | https://release-monitoring.org/project/015330 | 1.7.0        | 1.8.0        |     
                        log4qt |  DISTRO  | https://release-monitoring.org/project/180409 | 1.5.1        | 2.0.1        |     
                         lrzip |  DISTRO  | https://release-monitoring.org/project/001842 | 0.651        | 0.660        |     
                        lsscsi |  DISTRO  | https://release-monitoring.org/project/001845 | 0.32         | 0.33         |     
              lttng-babeltrace |  DISTRO  | https://release-monitoring.org/project/000155 | 1.5.7        | 1.5.11       |     
                           lua |  DISTRO  | https://release-monitoring.org/project/001847 | 5.1.5        | 5.5.1        |     
                lua-resty-http |  DISTRO  | https://release-monitoring.org/project/013887 | 0.15-0       | 0.18.0       |     
                      lua-zlib |  GUESS   | https://release-monitoring.org/project/380938 | 1.3-0        | 1.4          |     
                      luaposix |  DISTRO  | https://release-monitoring.org/project/011729 | 37.0         | 39           |     
                      luksmeta |  DISTRO  | https://release-monitoring.org/project/011763 | 10           | 11           |     
                         lutok |  DISTRO  | https://release-monitoring.org/project/021509 | 0.4          | 0.7.1        | ORPH
                           luv |  DISTRO  | https://release-monitoring.org/project/021510 | 1.53.0-0     | 1.53.0-1     | ORPH
                          lvm2 |  DISTRO  | https://release-monitoring.org/project/005354 | 2.03.31      | 2.03.44      | ORPH
                           lxc |  DISTRO  | https://release-monitoring.org/project/001860 | 6.0.6        | 7.0.0        |     
                          lynx |  DISTRO  | https://release-monitoring.org/project/001863 | 2.9.2        | 2.9.3        |     
                           lz4 |  DISTRO  | https://release-monitoring.org/project/001865 | 1.10.0       | 1.11.1       | ORPH
                         lzlib |  DISTRO  | https://release-monitoring.org/project/021513 | 0.4.1.53-4   | 0.4.3        |     
                    lzma-alone |  DISTRO  | https://release-monitoring.org/project/145824 | 9.22         | 26.06        | ORPH
                  makedumpfile |  DISTRO  | https://release-monitoring.org/project/131396 | 1.7.8        | 1.8.0        |     
                       mariadb |  DISTRO  | https://release-monitoring.org/project/001887 | 10.11.18     | 13.2.1       |     
              matchbox-desktop |  DISTRO  | https://release-monitoring.org/project/235369 | 0.9.1        | 2.0          | ORPH
                         matio |  DISTRO  | https://release-monitoring.org/project/001893 | 1.5.26       | 1.5.30       |     
                          mawk |  DISTRO  | https://release-monitoring.org/project/001953 | 1.3.4-202... | 1.3.4-202... |     
                       mbedtls |  DISTRO  | https://release-monitoring.org/project/013824 | 3.6.7        | 4.3.0        |     
                        mbpfan |  DISTRO  | https://release-monitoring.org/project/115980 | 2.4.0        | 2.5.0        |     
                        mbpoll |  DISTRO  | https://release-monitoring.org/project/368619 | 1.5.2        | 1.5.4        |     
                       mbuffer |  DISTRO  | https://release-monitoring.org/project/015518 | 20220418     | 20261024     |     
                        mcelog |  DISTRO  | https://release-monitoring.org/project/008093 | 210          | 214          |     
                         mdevd |  DISTRO  | https://release-monitoring.org/project/016553 | 0.1.6.5      | 0.1.8.2      |     
                     memcached |  DISTRO  | https://release-monitoring.org/project/001965 | 1.6.45       | 1.6.47       | ORPH
                     memtest86 |  DISTRO  | https://release-monitoring.org/project/001966 | 8.00         | 9.10         |     
                    menu-cache |  DISTRO  | https://release-monitoring.org/project/001968 | 1.1.0        | 1.1.1        | ORPH
                      mfgtools |  DISTRO  | https://release-monitoring.org/project/021519 | 0.02         | 2.8.0        |     
                            mg |  DISTRO  | https://release-monitoring.org/project/131079 | 4.7          | 4.8          |     
microchip-hss-payload-gener... |  DISTRO  | https://release-monitoring.org/project/368767 | 2024.06      | 2026.10      |     
                   micropython |  DISTRO  | https://release-monitoring.org/project/010539 | 1.28.0       | 1.29.0       |     
                      minetest |  DISTRO  | https://release-monitoring.org/project/001978 | 5.6.1        | 5.18.1       |     
                 minetest-game |  DISTRO  | https://release-monitoring.org/project/021522 | 5.6.1        | 5.8.0        |     
                      minisign |  DISTRO  | https://release-monitoring.org/project/021110 | 0.12         | 2.0.1        |     
                     minissdpd |  DISTRO  | https://release-monitoring.org/project/057838 | 1.6.0        | 1.6.1        |     
                       minizip |  DISTRO  | https://release-monitoring.org/project/301509 | 4.0.3        | 4.2.2        |     
                        moarvm |  DISTRO  | https://release-monitoring.org/project/021100 | 2024.12      | 2026.11      |     
mobile-broadband-provider-info |  DISTRO  | https://release-monitoring.org/project/010267 | 20251101     | 20261111     | ORPH
                 moby-buildkit |  DISTRO  | https://release-monitoring.org/project/020836 | 0.11.6       | 0.35.2       |     
                  modsecurity2 |  DISTRO  | https://release-monitoring.org/project/068638 | 2.9.12       | 3.0.17       |     
                       mokutil |  DISTRO  | https://release-monitoring.org/project/246006 | 0.7.2        | 0.7.3        |     
                         monit |  DISTRO  | https://release-monitoring.org/project/005483 | 6.0.0        | 6.1.0        |     
                          mono |  DISTRO  | https://release-monitoring.org/project/006360 | 6.12.0.182   | 6.14.1       |     
                           mpd |  DISTRO  | https://release-monitoring.org/project/014864 | 0.24.20      | 0.25.2       |     
                       mpd-mpc |  DISTRO  | https://release-monitoring.org/project/009784 | 0.35         | 0.36         |     
                        mpg123 |  DISTRO  | https://release-monitoring.org/project/012413 | 1.33.7       | 1.34.1       |     
                           mpv |  DISTRO  | https://release-monitoring.org/project/005348 | 0.40.0       | 0.42.0       |     
                       msgpack |  DISTRO  | https://release-monitoring.org/project/012278 | 7.0.0        | 9.0.0        |     
                         msmtp |  DISTRO  | https://release-monitoring.org/project/002024 | 1.8.32       | 1.8.34       |     
                        mtools |  DISTRO  | https://release-monitoring.org/project/002028 | 4.0.49       | 4.0.50       | ORPH
                           mtr |  DISTRO  | https://release-monitoring.org/project/002029 | 0.95         | 0.96         | ORPH
                      multicat |  DISTRO  | https://release-monitoring.org/project/021734 | 2.3          | 2.4          | ORPH
               multipath-tools |  DISTRO  | https://release-monitoring.org/project/000424 | 0.9.8        | 0.15.1       |     
                         mupdf |  DISTRO  | https://release-monitoring.org/project/002034 | 1.23.9       | 1.28.7       |     
                          mutt |  DISTRO  | https://release-monitoring.org/project/002035 | 2.4.1        | 2.4.3        |     
                          mxml |  DISTRO  | https://release-monitoring.org/project/013545 | 3.3.1        | 4.0.7        |     
                       mxt-app |  DISTRO  | https://release-monitoring.org/project/373381 | 1.45         | 1.53         |     
                          nano |  DISTRO  | https://release-monitoring.org/project/002046 | 9.2          | 9.3          | ORPH
                       nanomsg |  DISTRO  | https://release-monitoring.org/project/014540 | 1.2.2        | 1.3.0        |     
                          nasm |  DISTRO  | https://release-monitoring.org/project/002048 | 2.16.03      | 3.02         | ORPH
                           nbd |  DISTRO  | https://release-monitoring.org/project/002052 | 3.26.1       | 3.27.1       | ORPH
                          ncdu |  DISTRO  | https://release-monitoring.org/project/006045 | 1.22         | 2.13.0       |     
                         ncmpc |  DISTRO  | https://release-monitoring.org/project/002055 | 0.52         | 0.56         |     
                       ncurses |  DISTRO  | https://release-monitoring.org/project/002057 | 6.6-20251231 | 6.6-20261212 | ORPH
                        ndisc6 |  DISTRO  | https://release-monitoring.org/project/021531 | 1.0.7        | 1.0.9        | ORPH
                         neard |  DISTRO  | https://release-monitoring.org/project/021866 | 0.19         | 0.20         |     
                       nerdctl |  DISTRO  | https://release-monitoring.org/project/242901 | 1.7.3        | 2.4.3        |     
                      netavark |  DISTRO  | https://release-monitoring.org/project/242639 | v1.17.1      | 2.1.0        | ORPH
                       netbird |  GUESS   | https://release-monitoring.org/project/383363 | 0.81.5       | 0.85.1       |     
                netcat-openbsd |  DISTRO  | https://release-monitoring.org/project/021534 | 1.234        | 1.239        | ORPH
                       netdata |  DISTRO  | https://release-monitoring.org/project/011046 | 1.37.1       | 2.13.0       |     
                       nethogs |  DISTRO  | https://release-monitoring.org/project/002065 | 0.8.8        | 0.9.0        |     
                       netifrc |  DISTRO  | https://release-monitoring.org/project/021917 | 0.7.3        | 0.7.14       |     
                     netopeer2 |  DISTRO  | https://release-monitoring.org/project/114978 | 2.4.5        | 2.8.21       |     
                       netsurf |  DISTRO  | https://release-monitoring.org/project/005386 | 3.10         | 3.11         | ORPH
                       nettest |  DISTRO  | https://release-monitoring.org/project/392517 | 2.1.3        | 2.2.0        |     
                        nettle |  DISTRO  | https://release-monitoring.org/project/002073 | 3.10.2       | 4.0          | ORPH
       network-manager-openvpn |  DISTRO  | https://release-monitoring.org/project/069977 | 1.12.0       | 1.12.5       |     
                         nginx |  DISTRO  | https://release-monitoring.org/project/005413 | 1.30.8       | 1.30.9       | ORPH
                        ngircd |  DISTRO  | https://release-monitoring.org/project/002083 | 26.1         | 29           | ORPH
                           nim |  DISTRO  | https://release-monitoring.org/project/016496 | 2.2.12       | 2.4.2        |     
                          nmap |  DISTRO  | https://release-monitoring.org/project/002096 | 7.992        | 7.993        | ORPH
                           nnn |  DISTRO  | https://release-monitoring.org/project/017080 | 5.1          | 5.3          |     
                    nodejs-bin |  DISTRO  | https://release-monitoring.org/project/008251 | 22.23.5      | 26.15.0      |     
                    nodejs-src |  DISTRO  | https://release-monitoring.org/project/008251 | 22.23.5      | 26.15.0      |     
                          noip |  DISTRO  | https://release-monitoring.org/project/021539 | 2.1.9        | 3.3.0        | ORPH
                          norm |  DISTRO  | https://release-monitoring.org/project/021540 | 1.5.8        | 1.5.9        | ORPH
                 nss-pam-ldapd |  DISTRO  | https://release-monitoring.org/project/021868 | 0.9.13       | 0.9.14       |     
                       ntfs-3g |  DISTRO  | https://release-monitoring.org/project/002504 | 2026.7.7     | 2026.11.30   | ORPH
                       nushell |  DISTRO  | https://release-monitoring.org/project/031106 | 0.108.0      | 0.117.0      | ORPH
                 nvidia-driver |  DISTRO  | https://release-monitoring.org/project/021843 | 390.151      | 390.157      | ORPH
               nvidia-modprobe |  DISTRO  | https://release-monitoring.org/project/141657 | 450.57       | 620.85.02    | ORPH
           nvidia-persistenced |  DISTRO  | https://release-monitoring.org/project/369496 | 580.95.05    | 620.85.02    |     
                          nvme |  DISTRO  | https://release-monitoring.org/project/009074 | 2.15         | 3.3          | ORPH
                  oath-toolkit |  DISTRO  | https://release-monitoring.org/project/002515 | 2.6.14       | 2.6.15       |     
                        octave |  DISTRO  | https://release-monitoring.org/project/002528 | 11.1.0       | 11.3.0       |     
                           odb |  DISTRO  | https://release-monitoring.org/project/002531 | 2.4.0        | 2.6.0        | ORPH
                         ofono |  DISTRO  | https://release-monitoring.org/project/016859 | 2.18         | 2.19         |     
                          ogre |  DISTRO  | https://release-monitoring.org/project/033334 | v14.4.1      | 14.6.4       |     
                    open-iscsi |  DISTRO  | https://release-monitoring.org/project/010861 | 2.1.9        | 2.1.13       |     
                     open-isns |  DISTRO  | https://release-monitoring.org/project/009393 | 0.102        | 0.103        |     
                     open-lldp |  DISTRO  | https://release-monitoring.org/project/115714 | 1.1.1        | 1.2.0        |     
                     open62541 |  DISTRO  | https://release-monitoring.org/project/016896 | v1.5.10      | 1.5.11       | ORPH
                        openal |  DISTRO  | https://release-monitoring.org/project/008172 | 1.24.3       | 1.25.2       | ORPH
                  opencl-clhpp |  DISTRO  | https://release-monitoring.org/project/271141 | 2025.07.22   | 2026.05.29   |     
                opencl-headers |  DISTRO  | https://release-monitoring.org/project/223257 | 2025.07.22   | 2026.05.29   |     
             opencl-icd-loader |  DISTRO  | https://release-monitoring.org/project/378666 | 2025.07.22   | 2026.05.29   |     
                  opencore-amr |  DISTRO  | https://release-monitoring.org/project/021548 | 0.1.5        | 0.1.6        | ORPH
                       opencsd |  DISTRO  | https://release-monitoring.org/project/368613 | 1.8.1        | 1.9.0        |     
                       opencv4 |  DISTRO  | https://release-monitoring.org/project/006615 | 4.14.0       | 5.1.0        |     
                openfpgaloader |  DISTRO  | https://release-monitoring.org/project/241709 | 1.1.1        | 1.2.0        |     
                      openipmi |  DISTRO  | https://release-monitoring.org/project/002549 | 2.0.36       | 2.0.39       | ORPH
                      openldap |  DISTRO  | https://release-monitoring.org/project/002551 | 2.6.14       | 2.7.2        |     
                       openmpi |  DISTRO  | https://release-monitoring.org/project/002554 | 4.1.8        | 5.0.11       |     
                        openrc |  DISTRO  | https://release-monitoring.org/project/011687 | 0.56         | 0.64.4       |     
                    openresolv |  DISTRO  | https://release-monitoring.org/project/021551 | 3.13.2       | 3.17.4       | ORPH
                   openvmtools |  DISTRO  | https://release-monitoring.org/project/010998 | 13.1.0-25... | 13.1.10      |     
                          opkg |  DISTRO  | https://release-monitoring.org/project/059397 | 0.7.0        | 0.9.0        | ORPH
                           orc |  DISTRO  | https://release-monitoring.org/project/002573 | 0.4.41       | 0.4.44       | ORPH
                        pahole |  DISTRO  | https://release-monitoring.org/project/231624 | 1.31         | 1.32         |     
                          palo |  GUESS   | https://release-monitoring.org/project/389410 | 2.29         | 2.30         |     
                         pango |  DISTRO  | https://release-monitoring.org/project/011783 | 1.58.0       | 1.58.3       | ORPH
                       pangomm |  DISTRO  | https://release-monitoring.org/project/007958 | 2.50.1       | 2.58.0       |     
                   pangomm2_46 |  DISTRO  | https://release-monitoring.org/project/369412 | 2.46.4       | 2.46.5       |     
                    parprouted |  DISTRO  | https://release-monitoring.org/project/010309 | 0.7          | 0.65         | ORPH
                        parsec |  DISTRO  | https://release-monitoring.org/project/183223 | 1.4.1        | 1.5.0        |     
                      patchelf |  DISTRO  | https://release-monitoring.org/project/002598 | 0.13         | 0.19.3       | ORPH
                     pax-utils |  DISTRO  | https://release-monitoring.org/project/002601 | 1.3.7        | 1.3.11       | ORPH
                       pcmanfm |  DISTRO  | https://release-monitoring.org/project/002607 | 1.3.2        | 1.4.0        |     
                     pcsc-lite |  DISTRO  | https://release-monitoring.org/project/002611 | 2.5.2        | 2.5.5        | ORPH
                          pdbg |  DISTRO  | https://release-monitoring.org/project/021378 | 3.5          | 3.6          |     
                      perftest |  DISTRO  | https://release-monitoring.org/project/017223 | 26.01.5      | 26.10.10     |     
             perl-convert-asn1 |  DISTRO  | https://release-monitoring.org/project/002722 | 0.34         | 0.37         |     
             perl-cookie-baker |  DISTRO  | https://release-monitoring.org/project/013847 | 0.12         | 0.14         |     
                perl-crypt-cbc |  DISTRO  | https://release-monitoring.org/project/011930 | 2.33         | 3.07         |     
        perl-crypt-openssl-aes |  DISTRO  | https://release-monitoring.org/project/002743 | 0.02         | 0.23         |     
        perl-crypt-openssl-rsa |  DISTRO  | https://release-monitoring.org/project/002748 | 0.33         | 0.41         |     
                perl-data-dump |  DISTRO  | https://release-monitoring.org/project/006648 | 1.25         | 1.28         |     
             perl-data-optlist |  DISTRO  | https://release-monitoring.org/project/002769 | 0.114        | 0.115        |     
               perl-date-manip |  DISTRO  | https://release-monitoring.org/project/002785 | 7.00         | 7.01         |     
                perl-dbd-mysql |  DISTRO  | https://release-monitoring.org/project/002807 | 4.046        | 5.014        |     
                      perl-dbi |  DISTRO  | https://release-monitoring.org/project/002811 | 1.643        | 1.656        |     
                       perl-gd |  DISTRO  | https://release-monitoring.org/project/012660 | 2.77         | 2.92         |     
              perl-html-parser |  DISTRO  | https://release-monitoring.org/project/002967 | 3.86         | 3.87         |     
       perl-http-entity-parser |  DISTRO  | https://release-monitoring.org/project/013850 | 0.25         | 0.26         |     
           perl-image-exiftool |  DISTRO  | https://release-monitoring.org/project/006175 | 12.50        | 13.68        |     
            perl-io-socket-ssl |  DISTRO  | https://release-monitoring.org/project/006569 | 2.080        | 2.099        |     
                perl-mail-dkim |  DISTRO  | https://release-monitoring.org/project/011868 | 1.20240923   | 1.20261116   |     
               perl-mime-tools |  DISTRO  | https://release-monitoring.org/project/011809 | 5.519        | 5.524        |     
              perl-mojolicious |  DISTRO  | https://release-monitoring.org/project/005966 | 9.49         | 9.55         |     
               perl-mozilla-ca |  DISTRO  | https://release-monitoring.org/project/003136 | 20261020     | 20261204     |     
                  perl-net-dns |  DISTRO  | https://release-monitoring.org/project/003147 | 1.57         | 1.58         |     
                    perl-plack |  DISTRO  | https://release-monitoring.org/project/006578 | 1.0054       | 1.0057       |     
                  perl-sys-cpu |  DISTRO  | https://release-monitoring.org/project/014338 | 0.52         | 0.61         |     
           perl-time-parsedate |  DISTRO  | https://release-monitoring.org/project/003469 | 2026.033     | 2026.0219    |     
                 perl-timedate |  DISTRO  | https://release-monitoring.org/project/003463 | 2.35         | 2.37         |     
                      perl-uri |  DISTRO  | https://release-monitoring.org/project/003485 | 5.37         | 5.40         |     
               perl-xml-libxml |  DISTRO  | https://release-monitoring.org/project/003527 | 2.0134       | 2.0213       |     
                           php |  DISTRO  | https://release-monitoring.org/project/003627 | 8.5.13       | 8.6.0        |     
                      php-amqp |  DISTRO  | https://release-monitoring.org/project/015603 | 2.2.0        | 2.3.0        |     
                      php-apcu |  DISTRO  | https://release-monitoring.org/project/011010 | 5.1.27       | 5.1.28       |     
                       php-pam |  DISTRO  | https://release-monitoring.org/project/241707 | 2.2.4        | 3.0.1        |     
                      php-ssh2 |  DISTRO  | https://release-monitoring.org/project/021742 | 1.4          | 1.6.1        | ORPH
                    php-xdebug |  DISTRO  | https://release-monitoring.org/project/013302 | 3.5.0        | 3.5.3        |     
                      pinentry |  DISTRO  | https://release-monitoring.org/project/003643 | 1.3.2        | 1.3.3        | ORPH
                      pipewire |  DISTRO  | https://release-monitoring.org/project/057357 | 1.6.6        | 1.6.12       |     
                       pkgconf |  DISTRO  | https://release-monitoring.org/project/012753 | 2.3.0        | 3.0.11       | ORPH
                      pngquant |  DISTRO  | https://release-monitoring.org/project/003674 | 2.18.0       | 3.0.3        |     
                      pocketpy |  DISTRO  | https://release-monitoring.org/project/379016 | 2.2.0        | 2.2.1        |     
                          poco |  DISTRO  | https://release-monitoring.org/project/005418 | 1.15.3       | 1.15.4       |     
                        podman |  DISTRO  | https://release-monitoring.org/project/093284 | v5.7.0       | 6.2.1        | ORPH
                          poke |  DISTRO  | https://release-monitoring.org/project/179926 | 3.0          | 5.0          | ORPH
               policycoreutils |  DISTRO  | https://release-monitoring.org/project/001717 | 3.10         | 3.12         | ORPH
                        polkit |  DISTRO  | https://release-monitoring.org/project/003682 | 126          | 128          |     
                       poppler |  DISTRO  | https://release-monitoring.org/project/003686 | 25.10.0      | 26.12.0      |     
                    postgresql |  DISTRO  | https://release-monitoring.org/project/005601 | 18.7         | 19.0         |     
                         pound |  DISTRO  | https://release-monitoring.org/project/005436 | 4.17         | 4.24         | ORPH
                 powerpc-utils |  DISTRO  | https://release-monitoring.org/project/010715 | 1.3.13       | 1.3.15       | ORPH
                      powertop |  DISTRO  | https://release-monitoring.org/project/003702 | 2.15         | 2.16.1       |     
                     procps-ng |  DISTRO  | https://release-monitoring.org/project/003708 | 4.0.6        | 4.0.8        | ORPH
                         procs |  DISTRO  | https://release-monitoring.org/project/076458 | 0.14.10      | 0.14.12      |     
                      protobuf |  DISTRO  | https://release-monitoring.org/project/003715 | 36.2         | 37.0         |     
                proxychains-ng |  DISTRO  | https://release-monitoring.org/project/006499 | 4.16         | 4.18         | ORPH
          pru-software-support |  DISTRO  | https://release-monitoring.org/project/021825 | v6.0.1       | 6.5.0        |     
                          ptpd |  GUESS   | https://release-monitoring.org/project/003726 | 1.1.0        | 2.3.1        | ORPH
        python-aiohttp-remotes |  DISTRO  | https://release-monitoring.org/project/021248 | 1.3.0        | 1.4.0        |     
   python-argon2-cffi-bindings |  DISTRO  | https://release-monitoring.org/project/241938 | 25.1.0       | 26.2.0       |     
                 python-base58 |  DISTRO  | https://release-monitoring.org/project/063850 | 2.1.1        | 2.2.0        |     
              python-bitstring |  DISTRO  | https://release-monitoring.org/project/014665 | 4.4.0        | 5.0.0        |     
                  python-boto3 |  DISTRO  | https://release-monitoring.org/project/029737 | 1.44.15      | 1.44.23      |     
               python-botocore |  DISTRO  | https://release-monitoring.org/project/008748 | 1.44.15      | 1.44.23      |     
                python-cheetah |  DISTRO  | https://release-monitoring.org/project/013246 | 3.2.6.post2  | 3.4.0        |     
                python-cramjam |  DISTRO  | https://release-monitoring.org/project/083464 | 2.14.0       | 2.15.0       |     
           python-cryptography |  DISTRO  | https://release-monitoring.org/project/005532 | 50.0.2       | 51.0.1       |     
               python-dateutil |  DISTRO  | https://release-monitoring.org/project/005621 | 2.9.0        | 4.0.0        |     
               python-engineio |  DISTRO  | https://release-monitoring.org/project/015064 | 4.15.2       | 4.15.3       |     
                python-esptool |  DISTRO  | https://release-monitoring.org/project/011619 | 5.4.0        | 5.7.0        |     
                python-fastapi |  DISTRO  | https://release-monitoring.org/project/047977 | 0.167.0      | 0.168.0      |     
               python-filelock |  DISTRO  | https://release-monitoring.org/project/011739 | 4.4.2        | 4.5.3        |     
            python-flatbuffers |  DISTRO  | https://release-monitoring.org/project/085010 | 25.9.23      | 26.12.11     |     
              python-flit-core |  DISTRO  | https://release-monitoring.org/project/044841 | 3.12.0       | 4.2.0        |     
                python-gobject |  DISTRO  | https://release-monitoring.org/project/013158 | 3.58.1       | 3.58.2       |     
              python-httpcore2 |  DISTRO  | https://release-monitoring.org/project/392784 | 2.17.0       | 2.18.1       |     
                 python-httpx2 |  DISTRO  | https://release-monitoring.org/project/390460 | 2.17.0       | 2.18.1       |     
                 python-hwdata |  DISTRO  | https://release-monitoring.org/project/011771 | 2.4.1        | 2.4.3-1      |     
                   python-idna |  DISTRO  | https://release-monitoring.org/project/005487 | 3.21         | 3.22         |     
                  python-iwlib |  DISTRO  | https://release-monitoring.org/project/051611 | 1.7.0        | 1.8.0        |     
                python-libyang |  DISTRO  | https://release-monitoring.org/project/035917 | 3.3.0        | 5.1.0        |     
            python-marshmallow |  DISTRO  | https://release-monitoring.org/project/008079 | 4.3.1        | 4.4.0        |     
             python-matplotlib |  DISTRO  | https://release-monitoring.org/project/003919 | 3.10.9       | 3.11.2       |     
                 python-memray |  DISTRO  | https://release-monitoring.org/project/267110 | 1.19.1       | 1.21.0       |     
              python-ml-dtypes |  DISTRO  | https://release-monitoring.org/project/330555 | 0.5.4        | 0.7.0        |     
         python-more-itertools |  DISTRO  | https://release-monitoring.org/project/012201 | 11.1.0       | 11.2.1       |     
                   python-mpd2 |  DISTRO  | https://release-monitoring.org/project/019721 | 3.1.1        | 3.1.2        |     
                   python-mypy |  DISTRO  | https://release-monitoring.org/project/008453 | 1.19.1       | 2.4.1        |     
                  python-numpy |  DISTRO  | https://release-monitoring.org/project/002509 | 2.4.0        | 2.5.5        |     
              python-paho-mqtt |  DISTRO  | https://release-monitoring.org/project/006084 | 2.1.0        | 2.2.0        |     
              python-periphery |  DISTRO  | https://release-monitoring.org/project/021705 | 2.4.2        | 2.5.0        |     
               python-protobuf |  DISTRO  | https://release-monitoring.org/project/003715 | 36.2         | 37.0         |     
                  python-pydal |  DISTRO  | https://release-monitoring.org/project/021582 | 20260520.0   | 20260818.1   |     
               python-pydantic |  DISTRO  | https://release-monitoring.org/project/039654 | 2.14.2       | 2.14.4       |     
          python-pydantic-core |  DISTRO  | https://release-monitoring.org/project/273695 | 2.50.2       | 2.50.5       |     
                python-pymupdf |  DISTRO  | https://release-monitoring.org/project/017320 | 1.23.22      | 2.2          |     
              python-pyopenssl |  DISTRO  | https://release-monitoring.org/project/005535 | 26.4.0       | 26.5.1       |     
                  python-pypng |  DISTRO  | https://release-monitoring.org/project/006706 | 0.20220715.0 | 0.20250521.0 |     
                  python-pyqt5 |  DISTRO  | https://release-monitoring.org/project/020104 | 5.15.6       | 5.15.11      |     
               python-pyroute2 |  DISTRO  | https://release-monitoring.org/project/020081 | 0.9.7        | 0.9.8        |     
                 python-pysnmp |  DISTRO  | https://release-monitoring.org/project/012027 | 7.1.35       | 7.1.36       |     
                  python-pyzmq |  DISTRO  | https://release-monitoring.org/project/004104 | 25.1.2       | 27.3.0       |     
                  python-scipy |  DISTRO  | https://release-monitoring.org/project/004768 | 1.17.1       | 1.18.1       |     
             python-sentry-sdk |  DISTRO  | https://release-monitoring.org/project/021603 | 3.1.0        | 3.2.0b1      |     
                    python-sip |  DISTRO  | https://release-monitoring.org/project/013626 | 4.19.25      | 6.17.3       |     
                 python-smmap2 |  DISTRO  | https://release-monitoring.org/project/012729 | 5.0.3        | 6.0.0        |     
               python-socketio |  DISTRO  | https://release-monitoring.org/project/021611 | 5.19.0       | 5.19.1       |     
              python-soupsieve |  DISTRO  | https://release-monitoring.org/project/027570 | 4.1.4        | 4.1.5        |     
                python-systemd |  DISTRO  | https://release-monitoring.org/project/007314 | 235          | 236          |     
                python-tempora |  DISTRO  | https://release-monitoring.org/project/021225 | 5.8.1        | 5.13.0       |     
                  python-typer |  DISTRO  | https://release-monitoring.org/project/058739 | 0.28.0       | 0.29.3       |     
               python-uv-build |  DISTRO  | https://release-monitoring.org/project/377550 | 0.13.14      | 0.13.15      |     
                 python-web2py |  DISTRO  | https://release-monitoring.org/project/020617 | v3.1.1       | 3.4.1        |     
             python-xlsxwriter |  DISTRO  | https://release-monitoring.org/project/012031 | 3.3.5        | 3.3.6        |     
                  python-zlmdb |  DISTRO  | https://release-monitoring.org/project/066674 | 23.1.1       | 26.11.1      |     
                           qbe |  DISTRO  | https://release-monitoring.org/project/371270 | 1.2          | 1.3          |     
          qcom-db410c-firmware |  DISTRO  | https://release-monitoring.org/project/235382 | 1034.2.1     | 1036.1       |     
                          qemu |  DISTRO  | https://release-monitoring.org/project/013607 | 11.1.3       | 11.1.4       |     
                         qlibc |  DISTRO  | https://release-monitoring.org/project/021737 | 2.4.7        | 2.5.1        | ORPH
               qoriq-mc-binary |  DISTRO  | https://release-monitoring.org/project/377827 | 10.39.0      | 10.300.138   |     
                qoriq-mc-utils |  DISTRO  | https://release-monitoring.org/project/377824 | 10.39.0      | 10.41.0      |     
                   qpid-proton |  DISTRO  | https://release-monitoring.org/project/015198 | 0.40.0       | 0.41.1       |     
                       qt5coap |  DISTRO  | https://release-monitoring.org/project/007927 | 5.15.2       | 6.12.1       |     
                        qt5knx |  DISTRO  | https://release-monitoring.org/project/007927 | 5.15.2       | 6.12.1       |     
                       qt5mqtt |  DISTRO  | https://release-monitoring.org/project/007927 | 5.15.2       | 6.12.1       |     
                      qt5opcua |  DISTRO  | https://release-monitoring.org/project/007927 | 5.15.2       | 6.12.1       |     
                  qt5webengine |  DISTRO  | https://release-monitoring.org/project/007927 | 5.15.19      | 6.12.1       |     
                     quotatool |  DISTRO  | https://release-monitoring.org/project/004146 | 1.6.4        | 1.8.0        | ORPH
                    rabbitmq-c |  DISTRO  | https://release-monitoring.org/project/013768 | 0.14.0       | 0.18.1       |     
                         ragel |  DISTRO  | https://release-monitoring.org/project/012105 | 6.10         | 7.1.0        | ORPH
                     rasdaemon |  DISTRO  | https://release-monitoring.org/project/377958 | 0.8.4        | 1.0.1        |     
           raspberrypi-usbboot |  DISTRO  | https://release-monitoring.org/project/115700 | 20250227-... | 20261202-... | ORPH
                     rdma-core |  DISTRO  | https://release-monitoring.org/project/012907 | 62.0         | 66.0         |     
                         redis |  DISTRO  | https://release-monitoring.org/project/004181 | 8.10.3       | 8.12.2       |     
                     refpolicy |  DISTRO  | https://release-monitoring.org/project/021663 | 2.20250923   | 2.20260922   |     
                        reproc |  DISTRO  | https://release-monitoring.org/project/151400 | 14.2.4       | 14.2.8       |     
                   restorecond |  DISTRO  | https://release-monitoring.org/project/001717 | 3.10         | 3.12         | ORPH
                         rhash |  DISTRO  | https://release-monitoring.org/project/013843 | 1.4.4        | 1.4.6        | ORPH
                       ripgrep |  DISTRO  | https://release-monitoring.org/project/015461 | 14.1.1       | 16.0.0       |     
                        rlwrap |  DISTRO  | https://release-monitoring.org/project/004199 | 0.46.1       | 0.48         |     
                       rocksdb |  DISTRO  | https://release-monitoring.org/project/015560 | 11.0.4       | 11.14.0      |     
                       rsyslog |  DISTRO  | https://release-monitoring.org/project/004218 | 8.2510.0     | 8.2612.1     |     
                      rt-tests |  DISTRO  | https://release-monitoring.org/project/059450 | 2.8          | 2.11         |     
                      rtorrent |  DISTRO  | https://release-monitoring.org/project/004221 | 0.15.3       | 0.16.29      | ORPH
                          runc |  DISTRO  | https://release-monitoring.org/project/007462 | 1.5.3        | 1.6.0        |     
                         rygel |  DISTRO  | https://release-monitoring.org/project/004751 | 0.42.5       | 46.1         |     
                    s390-tools |  DISTRO  | https://release-monitoring.org/project/010714 | 2.44.0       | 2.44.1       |     
                            s6 |  DISTRO  | https://release-monitoring.org/project/005485 | 2.13.1.0     | 2.15.1.1     |     
                        s6-dns |  DISTRO  | https://release-monitoring.org/project/016547 | 2.4.0.0      | 2.4.1.3      |     
                 s6-linux-init |  DISTRO  | https://release-monitoring.org/project/016552 | 1.1.2.1      | 1.2.0.2      |     
                s6-linux-utils |  DISTRO  | https://release-monitoring.org/project/016551 | 2.6.2.1      | 2.6.4.1      |     
                 s6-networking |  DISTRO  | https://release-monitoring.org/project/016550 | 2.7.0.4      | 2.8.0.1      |     
             s6-portable-utils |  DISTRO  | https://release-monitoring.org/project/016549 | 2.3.0.4      | 2.3.1.2      |     
                         s6-rc |  DISTRO  | https://release-monitoring.org/project/016548 | 0.5.5.0      | 0.8.0.2      |     
                      safeclib |  DISTRO  | https://release-monitoring.org/project/021385 | 3.9.1        | 08032024     |     
                  sane-airscan |  DISTRO  | https://release-monitoring.org/project/121086 | 0.99.37      | 0.99.38      |     
                           sbc |  DISTRO  | https://release-monitoring.org/project/016338 | 2.1          | 2.2          |     
                         scdoc |  DISTRO  | https://release-monitoring.org/project/068662 | 1.11.4       | 1.11.5       |     
                        scrypt |  DISTRO  | https://release-monitoring.org/project/021238 | 1.3.2        | 1.3.3        |     
                     sdbus-cpp |  DISTRO  | https://release-monitoring.org/project/070626 | 2.3.1        | 2.4.0        |     
                           sdl |  DISTRO  | https://release-monitoring.org/project/004777 | 1.2.15       | 3.4.22       | ORPH
                    sdl2_image |  DISTRO  | https://release-monitoring.org/project/004781 | 2.8.12       | 3.4.10       |     
                    sdl2_mixer |  DISTRO  | https://release-monitoring.org/project/004782 | 2.6.3        | 3.2.6        | ORPH
                      sdl2_net |  DISTRO  | https://release-monitoring.org/project/004783 | 2.2.0        | 3.2.0        | ORPH
                          sdl3 |  DISTRO  | https://release-monitoring.org/project/375746 | 3.4.20       | 3.4.22       |     
                    sdl3_image |  DISTRO  | https://release-monitoring.org/project/004781 | 3.4.6        | 3.4.10       |     
                       sdl_gfx |  DISTRO  | https://release-monitoring.org/project/004778 | 2.0.23       | 2.0.27       | ORPH
                     sdl_sound |  DISTRO  | https://release-monitoring.org/project/010262 | 1.0.3        | 2.0.6        | ORPH
                         seatd |  DISTRO  | https://release-monitoring.org/project/234932 | 0.9.1        | 0.9.3        | ORPH
                       sedutil |  DISTRO  | https://release-monitoring.org/project/015203 | 1.20.0       | 1.49.13      |     
                selinux-python |  DISTRO  | https://release-monitoring.org/project/001717 | 3.10         | 3.12         |     
                semodule-utils |  DISTRO  | https://release-monitoring.org/project/001717 | 3.10         | 3.12         | ORPH
                 sentry-native |  DISTRO  | https://release-monitoring.org/project/135639 | 0.4.1        | 0.17.8       |     
                       ser2net |  DISTRO  | https://release-monitoring.org/project/021655 | 4.6.8        | 4.6.11       |     
                          serd |  DISTRO  | https://release-monitoring.org/project/230531 | 0.32.8       | 0.32.10      |     
                       setools |  DISTRO  | https://release-monitoring.org/project/008951 | 4.5.1        | 4.7.1        | ORPH
                     sg3_utils |  DISTRO  | https://release-monitoring.org/project/004801 | 1.48         | 1.49         |     
                        shadow |  DISTRO  | https://release-monitoring.org/project/004802 | 4.18.0       | 4.20.4       |     
              shared-mime-info |  DISTRO  | https://release-monitoring.org/project/005524 | 1.12         | 2.5.1        | ORPH
                   shellinabox |  DISTRO  | https://release-monitoring.org/project/009501 | 2.20         | 2.21         |     
              signal-estimator |  DISTRO  | https://release-monitoring.org/project/284559 | v0.0.4       | 0.1.0        | ORPH
                       siproxd |  DISTRO  | https://release-monitoring.org/project/179540 | 0.8.3        | 0.8.4        |     
                       skalibs |  DISTRO  | https://release-monitoring.org/project/005486 | 2.14.3.0     | 2.16.0.0     |     
                         slirp |  DISTRO  | https://release-monitoring.org/project/096796 | 4.9.1        | 4.9.8        | ORPH
                   slirp4netns |  DISTRO  | https://release-monitoring.org/project/096795 | 1.3.3        | 1.3.8        |     
                        snappy |  DISTRO  | https://release-monitoring.org/project/004844 | 1.2.2        | 1.3.1        | ORPH
                        sngrep |  DISTRO  | https://release-monitoring.org/project/017075 | 1.8.2        | 1.10.0       | ORPH
                        snmppp |  DISTRO  | https://release-monitoring.org/project/021318 | 3.6.5        | 4.0.3        |     
                        snooze |  DISTRO  | https://release-monitoring.org/project/376662 | 0.5          | 0.6          |     
                        snort3 |  DISTRO  | https://release-monitoring.org/project/013263 | 3.12.2.0     | 3.13.3.0     |     
                     soapy-sdr |  DISTRO  | https://release-monitoring.org/project/014536 | 0.8.1        | 0.9.0        | ORPH
                       solarus |  DISTRO  | https://release-monitoring.org/project/021319 | 1.6.5        | 2.1.4        |     
       sound-theme-freedesktop |  DISTRO  | https://release-monitoring.org/project/010152 | 0.7          | 0.8          |     
                       spandsp |  DISTRO  | https://release-monitoring.org/project/012600 | 3.1.1        | 3.1.2        |     
                    spawn-fcgi |  DISTRO  | https://release-monitoring.org/project/005388 | 1.6.4        | 1.6.6        | ORPH
                         spice |  DISTRO  | https://release-monitoring.org/project/004871 | 0.15.2       | 0.16.0       | ORPH
                spice-protocol |  DISTRO  | https://release-monitoring.org/project/014892 | 0.14.4       | 0.14.5       | ORPH
                 spirv-headers |  DISTRO  | https://release-monitoring.org/project/230542 | 1.4.357.0    | 2026.08.0    | ORPH
         spirv-llvm-translator |  DISTRO  | https://release-monitoring.org/project/227273 | 23.1.1       | 23.1.4       | ORPH
                   spirv-tools |  DISTRO  | https://release-monitoring.org/project/334920 | 1.4.357.0    | 1.4.363.0    | ORPH
                     sqlcipher |  DISTRO  | https://release-monitoring.org/project/011213 | 4.5.5        | 4.21.0       |     
                         squid |  DISTRO  | https://release-monitoring.org/project/004880 | 7.7          | 7.8          | ORPH
                        sratom |  DISTRO  | https://release-monitoring.org/project/014903 | 0.6.14       | 0.6.22       |     
                         sshfs |  DISTRO  | https://release-monitoring.org/project/011058 | 3.7.6        | 3.7.7        | ORPH
                          sslh |  DISTRO  | https://release-monitoring.org/project/006184 | 2.0.1        | 2.3.1        | ORPH
             start-stop-daemon |  DISTRO  | https://release-monitoring.org/project/008127 | 1.20.7.1     | 1.23.12      | ORPH
                        stella |  DISTRO  | https://release-monitoring.org/project/006861 | 6.7.1        | 7.0c         |     
                     stress-ng |  DISTRO  | https://release-monitoring.org/project/012538 | 0.21.02      | 0.22.03      |     
                    strongswan |  DISTRO  | https://release-monitoring.org/project/004899 | 6.0.5        | 6.2.0        |     
                       stunnel |  DISTRO  | https://release-monitoring.org/project/004901 | 5.80         | 5.82         |     
                    subversion |  DISTRO  | https://release-monitoring.org/project/004905 | 1.14.5       | 1.15.0       |     
                   superiotool |  DISTRO  | https://release-monitoring.org/project/010128 | 24.05        | 26.09        |     
                      supertux |  DISTRO  | https://release-monitoring.org/project/004911 | 0.6.3        | 0.7.0.2      |     
                      suricata |  DISTRO  | https://release-monitoring.org/project/010925 | 8.0.7        | 8.0.8        |     
                        swaybg |  DISTRO  | https://release-monitoring.org/project/020562 | 1.2.1        | 1.2.2        |     
                         swipl |  DISTRO  | https://release-monitoring.org/project/236197 | 10.0.2       | 11.1.1       |     
                       synergy |  DISTRO  | https://release-monitoring.org/project/005718 | 2.0.12-beta  | 2.3.2        |     
                        sysdig |  DISTRO  | https://release-monitoring.org/project/016898 | 0.29.3       | 0.41.4       |     
                     syslog-ng |  DISTRO  | https://release-monitoring.org/project/004930 | 4.12.0       | 4.13.1       |     
                       sysprof |  DISTRO  | https://release-monitoring.org/project/021649 | 49.0         | 51.0         |     
                       sysrepo |  DISTRO  | https://release-monitoring.org/project/034820 | 3.7.11       | 5.2.27       |     
                   sysrepo-cpp |  DISTRO  | https://release-monitoring.org/project/388239 | 6            | 11           |     
                       sysstat |  DISTRO  | https://release-monitoring.org/project/004931 | 12.7.5       | 12.8.1       | ORPH
             systemd-bootchart |  DISTRO  | https://release-monitoring.org/project/011774 | 233          | 235          | ORPH
                      sysvinit |  DISTRO  | https://release-monitoring.org/project/021648 | 3.14         | 3.18         | ORPH
                     tailscale |  DISTRO  | https://release-monitoring.org/project/141585 | 1.106.4      | 1.106.5      |     
                           tbb |  DISTRO  | https://release-monitoring.org/project/008217 | 2021.12.0    | 2023.2.0     |     
                           tcl |  DISTRO  | https://release-monitoring.org/project/004941 | 9.0.3        | 9.1.0        | ORPH
                         tclap |  DISTRO  | https://release-monitoring.org/project/004942 | 1.2.4        | 1.6.0        | ORPH
                     tcpreplay |  DISTRO  | https://release-monitoring.org/project/013716 | 4.6.2        | 4.6.4        | ORPH
                      tealdeer |  DISTRO  | https://release-monitoring.org/project/084521 | 1.6.1        | 1.9.1        |     
               tensorflow-lite |  DISTRO  | https://release-monitoring.org/project/016141 | 2.11.0       | 2.22.0       |     
                   terminology |  DISTRO  | https://release-monitoring.org/project/004951 | 1.12.1       | 1.14.0       |     
                 tesseract-ocr |  DISTRO  | https://release-monitoring.org/project/004954 | 5.5.2        | 5.5.5        |     
                      thermald |  DISTRO  | https://release-monitoring.org/project/014500 | 2.5.13       | 2.15.10      |     
                           tig |  DISTRO  | https://release-monitoring.org/project/004969 | 2.6.0        | 2.6.1        |     
                          time |  DISTRO  | https://release-monitoring.org/project/004971 | 1.9          | 1.10         |     
                   timescaledb |  DISTRO  | https://release-monitoring.org/project/017545 | 2.32.1       | 2.32.3       |     
                      tinifier |  DISTRO  | https://release-monitoring.org/project/241900 | 4.1.0        | 5.1.3        |     
                      tinycbor |  DISTRO  | https://release-monitoring.org/project/021379 | 7.0          | 7.1          |     
                     tinyproxy |  DISTRO  | https://release-monitoring.org/project/008699 | 1.11.2       | 1.11.3       | ORPH
                       tinyssh |  DISTRO  | https://release-monitoring.org/project/014678 | 20240101     | 20261101     |     
                       tipidee |  DISTRO  | https://release-monitoring.org/project/373437 | 0.0.5.1      | 0.0.8.0      |     
                            tk |  DISTRO  | https://release-monitoring.org/project/011426 | 9.0.3        | 9.1.0        |     
                   tl-expected |  DISTRO  | https://release-monitoring.org/project/112689 | v1.0.0       | 1.3.1        |     
                     tpm-tools |  DISTRO  | https://release-monitoring.org/project/021640 | 1.3.9.1      | 1.3.9.2      |     
                    tpm2-abrmd |  DISTRO  | https://release-monitoring.org/project/016819 | 3.0.0        | 3.1.0        | ORPH
                          tree |  DISTRO  | https://release-monitoring.org/project/005006 | 2.2.1        | 2.3.2        |     
                   uboot-tools |  DISTRO  | https://release-monitoring.org/project/005022 | 2026.07      | 2026.10      | ORPH
                     ufs-utils |  DISTRO  | https://release-monitoring.org/project/377519 | 8.14.12      | 8.14.13      |     
                          uftp |  DISTRO  | https://release-monitoring.org/project/021638 | 5.0.3        | 5.0.5        | ORPH
                       uftrace |  DISTRO  | https://release-monitoring.org/project/195039 | 0.14         | 0.20         | ORPH
                           uhd |  DISTRO  | https://release-monitoring.org/project/012572 | 4.9.0.1      | 4.11.0.0     |     
                         ulogd |  DISTRO  | https://release-monitoring.org/project/005038 | 2.0.8        | 2.0.9        | ORPH
                       unbound |  DISTRO  | https://release-monitoring.org/project/005042 | 1.26.1       | 1.26.3       |     
                       unionfs |  DISTRO  | https://release-monitoring.org/project/017617 | 3.7          | 3.8          | ORPH
                         unrar |  DISTRO  | https://release-monitoring.org/project/013306 | 7.2.7        | 7.3.2        |     
                      upmpdcli |  DISTRO  | https://release-monitoring.org/project/015848 | 1.9.7        | 1.10.2       | ORPH
                        upower |  DISTRO  | https://release-monitoring.org/project/005056 | 0.99.19      | 1.91.5       |     
                           upx |  DISTRO  | https://release-monitoring.org/project/013737 | 4.2.1        | 5.3.1        |     
                      usbredir |  DISTRO  | https://release-monitoring.org/project/016012 | 0.14.0       | 0.15.0       | ORPH
                      usbutils |  DISTRO  | https://release-monitoring.org/project/005061 | 019          | 020          | ORPH
                     ustreamer |  DISTRO  | https://release-monitoring.org/project/314869 | 6.61         | 6.67         |     
                      utf8proc |  DISTRO  | https://release-monitoring.org/project/007455 | 2.10.0       | 2.12.0       | ORPH
                        utfcpp |  DISTRO  | https://release-monitoring.org/project/020545 | 4.2.1        | 5.0.1        |     
                    util-linux |  DISTRO  | https://release-monitoring.org/project/008179 | 2.41.6       | 2.42.4       |     
               util-linux-libs |  DISTRO  | https://release-monitoring.org/project/008179 | 2.41.6       | 2.42.4       |     
                  v4l2loopback |  DISTRO  | https://release-monitoring.org/project/010956 | 0.15.3       | 0.15.4       |     
                          vala |  DISTRO  | https://release-monitoring.org/project/005065 | 0.56.18      | 0.56.19      | ORPH
                      valgrind |  DISTRO  | https://release-monitoring.org/project/013639 | 3.27.1       | 3.28.1       | ORPH
                      valijson |  DISTRO  | https://release-monitoring.org/project/018452 | 1.0.2        | 1.1.5        | ORPH
                           vdr |  DISTRO  | https://release-monitoring.org/project/005069 | 2.6.5        | 2.8.4        | ORPH
         vdr-plugin-vnsiserver |  DISTRO  | https://release-monitoring.org/project/005080 | 1.8.0        | 1.8.4        | ORPH
                           vim |  DISTRO  | https://release-monitoring.org/project/005092 | 9.2.1509     | 9.2.1514     |     
                        vnstat |  DISTRO  | https://release-monitoring.org/project/007283 | 2.13         | 2.14         |     
                          volk |  DISTRO  | https://release-monitoring.org/project/147733 | 3.2.0        | 3.3.0        |     
                           vte |  DISTRO  | https://release-monitoring.org/project/010895 | 0.66.2       | 0.84.3       | ORPH
                vulkan-headers |  DISTRO  | https://release-monitoring.org/project/088835 | 1.4.317      | 1.4.371      | ORPH
                 vulkan-loader |  DISTRO  | https://release-monitoring.org/project/230557 | 1.4.317      | 1.4.371      | ORPH
                    vulkan-sdk |  DISTRO  | https://release-monitoring.org/project/370476 | 1.4.313.0    | 1.4.363.0    | ORPH
                  vulkan-tools |  DISTRO  | https://release-monitoring.org/project/242111 | 1.4.317      | 1.4.371      | ORPH
                       wavemon |  DISTRO  | https://release-monitoring.org/project/005120 | 0.9.5        | 0.9.7        | ORPH
                       wavpack |  DISTRO  | https://release-monitoring.org/project/005121 | 5.7.0        | 5.9.0        | ORPH
                       wayland |  DISTRO  | https://release-monitoring.org/project/010061 | 1.24.0       | 1.26.0       |     
                 wayland-utils |  DISTRO  | https://release-monitoring.org/project/129361 | 1.2.0        | 1.3.0        | ORPH
                     webkitgtk |  DISTRO  | https://release-monitoring.org/project/005355 | 2.52.4       | 2.54.4       |     
       webrtc-audio-processing |  DISTRO  | https://release-monitoring.org/project/015929 | 1.3          | 2.1          | ORPH
                        weston |  DISTRO  | https://release-monitoring.org/project/013745 | 16.0.0       | 16.0.2       |     
                         which |  DISTRO  | https://release-monitoring.org/project/005127 | 2.23         | 2.26         | ORPH
                          wine |  DISTRO  | https://release-monitoring.org/project/005134 | 11.0         | 11.23        |     
                   wireplumber |  DISTRO  | https://release-monitoring.org/project/235056 | 0.5.14       | 0.5.21       | ORPH
                     wireshark |  DISTRO  | https://release-monitoring.org/project/005137 | 4.6.10       | 5.0.0        |     
                       wolftpm |  DISTRO  | https://release-monitoring.org/project/256219 | 3.10.0       | 4.2.0        |     
                    wpan-tools |  DISTRO  | https://release-monitoring.org/project/021835 | 0.9          | 0.10         | ORPH
                     wpewebkit |  DISTRO  | https://release-monitoring.org/project/017557 | 2.50.5       | 2.54.4       |     
                       wtfutil |  DISTRO  | https://release-monitoring.org/project/243189 | 0.47.1       | 0.51.1       | ORPH
                        x11vnc |  DISTRO  | https://release-monitoring.org/project/010182 | 0.9.16       | 0.9.17       | ORPH
                        xapian |  DISTRO  | https://release-monitoring.org/project/015919 | 1.4.30       | 2.2.1        |     
                   xapp_bitmap |  DISTRO  | https://release-monitoring.org/project/000191 | 1.1.1        | 1.1.2        | ORPH
                  xapp_editres |  DISTRO  | https://release-monitoring.org/project/017160 | 1.0.9        | 1.1.1        | ORPH
                  xapp_fstobdf |  DISTRO  | https://release-monitoring.org/project/017156 | 1.0.7        | 1.0.8        | ORPH
                  xapp_iceauth |  DISTRO  | https://release-monitoring.org/project/015048 | 1.0.10       | 1.0.11       | ORPH
                      xapp_ico |  DISTRO  | https://release-monitoring.org/project/021722 | 1.0.6        | 1.0.7        | ORPH
                  xapp_listres |  DISTRO  | https://release-monitoring.org/project/017161 | 1.0.6        | 1.0.7        | ORPH
                     xapp_luit |  DISTRO  | https://release-monitoring.org/project/015047 | 1.1.1        | 20260907     | ORPH
              xapp_mkfontscale |  DISTRO  | https://release-monitoring.org/project/015043 | 1.2.3        | 1.2.4        | ORPH
                xapp_setxkbmap |  DISTRO  | https://release-monitoring.org/project/012314 | 1.3.4        | 1.3.5        | ORPH
                    xapp_xbiff |  DISTRO  | https://release-monitoring.org/project/015034 | 1.0.5        | 1.0.6        | ORPH
                    xapp_xcalc |  DISTRO  | https://release-monitoring.org/project/005164 | 1.1.2        | 1.1.3        | ORPH
               xapp_xclipboard |  DISTRO  | https://release-monitoring.org/project/015033 | 1.1.5        | 1.1.6        | ORPH
                   xapp_xclock |  DISTRO  | https://release-monitoring.org/project/015032 | 1.1.1        | 1.2.1        | ORPH
                    xapp_xedit |  DISTRO  | https://release-monitoring.org/project/005180 | 1.2.4        | 1.2.5        | ORPH
                      xapp_xev |  DISTRO  | https://release-monitoring.org/project/015026 | 1.2.6        | 1.2.7        | ORPH
                      xapp_xfd |  DISTRO  | https://release-monitoring.org/project/015024 | 1.1.4        | 1.1.6        | ORPH
                 xapp_xfontsel |  DISTRO  | https://release-monitoring.org/project/015023 | 1.1.1        | 1.1.2        | ORPH
                 xapp_xkbprint |  DISTRO  | https://release-monitoring.org/project/017159 | 1.0.7        | 1.0.8        | ORPH
                 xapp_xkbutils |  DISTRO  | https://release-monitoring.org/project/015016 | 1.0.6        | 1.0.7        | ORPH
                    xapp_xkill |  DISTRO  | https://release-monitoring.org/project/014993 | 1.0.6        | 1.0.7        | ORPH
                    xapp_xload |  DISTRO  | https://release-monitoring.org/project/014992 | 1.2.0        | 1.2.2        | ORPH
                 xapp_xlsatoms |  DISTRO  | https://release-monitoring.org/project/014990 | 1.1.4        | 1.1.5        | ORPH
               xapp_xlsclients |  DISTRO  | https://release-monitoring.org/project/014989 | 1.1.5        | 1.1.6        | ORPH
                 xapp_xlsfonts |  DISTRO  | https://release-monitoring.org/project/014964 | 1.0.8        | 1.0.9        | ORPH
                     xapp_xmag |  DISTRO  | https://release-monitoring.org/project/014963 | 1.0.8        | 1.0.9        | ORPH
                  xapp_xmodmap |  DISTRO  | https://release-monitoring.org/project/014960 | 1.0.11       | 1.0.12       | ORPH
                      xapp_xpr |  DISTRO  | https://release-monitoring.org/project/014959 | 1.2.0        | 1.2.1        | ORPH
                   xapp_xrandr |  DISTRO  | https://release-monitoring.org/project/014957 | 1.5.3        | 1.5.4        | ORPH
                     xapp_xrdb |  DISTRO  | https://release-monitoring.org/project/014956 | 1.2.2        | 1.2.3        | ORPH
                 xapp_xrefresh |  DISTRO  | https://release-monitoring.org/project/014955 | 1.1.0        | 1.1.1        | ORPH
                     xapp_xset |  DISTRO  | https://release-monitoring.org/project/014954 | 1.2.5        | 1.2.6        | ORPH
                 xapp_xsetroot |  DISTRO  | https://release-monitoring.org/project/014953 | 1.1.3        | 1.1.4        | ORPH
                 xapp_xstdcmap |  DISTRO  | https://release-monitoring.org/project/017150 | 1.0.5        | 1.0.6        | ORPH
                   xapp_xvinfo |  DISTRO  | https://release-monitoring.org/project/014951 | 1.1.5        | 1.1.6        | ORPH
                      xapp_xwd |  DISTRO  | https://release-monitoring.org/project/014950 | 1.0.9        | 1.0.10       | ORPH
                 xapp_xwininfo |  DISTRO  | https://release-monitoring.org/project/014949 | 1.1.6        | 1.1.7        | ORPH
                     xapp_xwud |  DISTRO  | https://release-monitoring.org/project/014948 | 1.0.7        | 1.0.8        | ORPH
                xdata_xbitmaps |  DISTRO  | https://release-monitoring.org/project/013645 | 1.1.3        | 1.1.4        | ORPH
                       xdotool |  DISTRO  | https://release-monitoring.org/project/008648 | 3.20211022.1 | 4.20260303.1 | ORPH
  xdriver_xf86-input-synaptics |  DISTRO  | https://release-monitoring.org/project/005239 | 1.10.0       | 1.10.1       | ORPH
    xdriver_xf86-input-vmmouse |  DISTRO  | https://release-monitoring.org/project/005244 | 13.2.0       | 13.2.1       | ORPH
              xfont_font-alias |  DISTRO  | https://release-monitoring.org/project/015059 | 1.0.5        | 1.0.6        | ORPH
               xfont_font-util |  DISTRO  | https://release-monitoring.org/project/015055 | 1.4.1        | 1.4.2        | ORPH
                      xfsprogs |  DISTRO  | https://release-monitoring.org/project/005188 | 6.19.0       | 7.3.0        | ORPH
              xkeyboard-config |  DISTRO  | https://release-monitoring.org/project/005191 | 2.38         | 2.49         | ORPH
                         xl2tp |  DISTRO  | https://release-monitoring.org/project/005193 | 1.3.19       | 1.3.21       | ORPH
                   xlib_libX11 |  DISTRO  | https://release-monitoring.org/project/001764 | 1.8.12       | 1.8.14       | ORPH
            xlib_libXcomposite |  DISTRO  | https://release-monitoring.org/project/001769 | 0.4.6        | 0.4.7        | ORPH
               xlib_libXdamage |  DISTRO  | https://release-monitoring.org/project/001771 | 1.1.6        | 1.1.7        | ORPH
                  xlib_libXext |  DISTRO  | https://release-monitoring.org/project/001774 | 1.3.6        | 1.3.7        | ORPH
                xlib_libXfont2 |  DISTRO  | https://release-monitoring.org/project/017165 | 2.0.9        | 2.0.10       | ORPH
                    xlib_libXi |  DISTRO  | https://release-monitoring.org/project/001778 | 1.8.2        | 1.8.4        | ORPH
              xlib_libXinerama |  DISTRO  | https://release-monitoring.org/project/001779 | 1.1.5        | 1.1.6        | ORPH
                   xlib_libXmu |  DISTRO  | https://release-monitoring.org/project/001785 | 1.2.1        | 1.3.1        | ORPH
                   xlib_libXpm |  DISTRO  | https://release-monitoring.org/project/001787 | 3.5.19       | 3.5.20       | ORPH
                xlib_libXrandr |  DISTRO  | https://release-monitoring.org/project/001788 | 1.5.4        | 1.5.5        | ORPH
               xlib_libXrender |  DISTRO  | https://release-monitoring.org/project/001789 | 0.9.12       | 0.9.13       | ORPH
                  xlib_libXtst |  DISTRO  | https://release-monitoring.org/project/001794 | 1.2.5        | 1.2.6        | ORPH
                  xlib_libXvMC |  DISTRO  | https://release-monitoring.org/project/001796 | 1.0.14       | 1.0.15       | ORPH
              xlib_libXxf86dga |  DISTRO  | https://release-monitoring.org/project/001797 | 1.1.6        | 1.1.7        | ORPH
               xlib_libXxf86vm |  DISTRO  | https://release-monitoring.org/project/001799 | 1.1.6        | 1.1.7        | ORPH
               xlib_libfontenc |  DISTRO  | https://release-monitoring.org/project/001613 | 1.1.8        | 1.1.10       | ORPH
               xlib_libxkbfile |  DISTRO  | https://release-monitoring.org/project/001781 | 1.1.3        | 1.2.0        | ORPH
                         xmrig |  DISTRO  | https://release-monitoring.org/project/017499 | 6.26.0       | 6.27.0       |     
                     xorgproto |  DISTRO  | https://release-monitoring.org/project/017190 | 2025.1       | 2026.1       | ORPH
                  xscreensaver |  DISTRO  | https://release-monitoring.org/project/005269 | 6.14         | 6.17         |     
           xserver_xorg-server |  DISTRO  | https://release-monitoring.org/project/005250 | 21.1.24      | 21.1.26      | ORPH
                xtables-addons |  DISTRO  | https://release-monitoring.org/project/007736 | 3.24         | 3.31         | ORPH
                         xterm |  DISTRO  | https://release-monitoring.org/project/005272 | 412          | 414          |     
              xutil_makedepend |  DISTRO  | https://release-monitoring.org/project/013528 | 1.0.9        | 1.0.10       | ORPH
                      xwayland |  DISTRO  | https://release-monitoring.org/project/180949 | 24.1.13      | 24.1.15      |     
                           yad |  DISTRO  | https://release-monitoring.org/project/005280 | 14.2         | 15.0         |     
                            yq |  DISTRO  | https://release-monitoring.org/project/303696 | 4.49.2       | 4.55.1       |     
                            z3 |  DISTRO  | https://release-monitoring.org/project/007812 | 4.16.0       | 5.5.0        |     
                        zabbix |  DISTRO  | https://release-monitoring.org/project/005492 | 7.2.15       | 8.0.0        |     
                          zbar |  DISTRO  | https://release-monitoring.org/project/013689 | 0.23.93      | 0.23.95      |     
                        zchunk |  DISTRO  | https://release-monitoring.org/project/178035 | 1.3.2        | 1.5.5        |     
                           zic |  DISTRO  | https://release-monitoring.org/project/016905 | 2026b        | 2026c        |     
                  zisofs-tools |  DISTRO  | https://release-monitoring.org/project/010520 | 1.1.11       | 1.1.11-5     | ORPH
                        zoxide |  DISTRO  | https://release-monitoring.org/project/098400 | 0.9.8        | 0.11.0       |     
                           zsh |  DISTRO  | https://release-monitoring.org/project/005307 | 5.9          | 5.9.2        |     
                     zxing-cpp |  DISTRO  | https://release-monitoring.org/project/101246 | 2.3.0        | 3.2.2        |     

Packages having CVEs
====================

CVEs for the 'master' branch
----------------------------

             name              |       CVE        |                             link                            
-------------------------------+------------------+--------------------------------------------------------------
                         argus | CVE-2011-3332    | https://security-tracker.debian.org/tracker/CVE-2011-3332   
                         asn1c | CVE-2017-12966   | https://security-tracker.debian.org/tracker/CVE-2017-12966  
                         asn1c | CVE-2020-23911   | https://security-tracker.debian.org/tracker/CVE-2020-23911  
                         asn1c | CVE-2020-23910   | https://security-tracker.debian.org/tracker/CVE-2020-23910  
                         avahi | CVE-2025-59529   | https://security-tracker.debian.org/tracker/CVE-2025-59529  
                    berkeleydb | CVE-2017-3610    | https://security-tracker.debian.org/tracker/CVE-2017-3610   
                    berkeleydb | CVE-2017-3616    | https://security-tracker.debian.org/tracker/CVE-2017-3616   
                    berkeleydb | CVE-2017-3608    | https://security-tracker.debian.org/tracker/CVE-2017-3608   
                    berkeleydb | CVE-2017-3604    | https://security-tracker.debian.org/tracker/CVE-2017-3604   
                    berkeleydb | CVE-2017-3614    | https://security-tracker.debian.org/tracker/CVE-2017-3614   
                    berkeleydb | CVE-2017-3617    | https://security-tracker.debian.org/tracker/CVE-2017-3617   
                    berkeleydb | CVE-2017-3606    | https://security-tracker.debian.org/tracker/CVE-2017-3606   
                    berkeleydb | CVE-2017-3607    | https://security-tracker.debian.org/tracker/CVE-2017-3607   
                    berkeleydb | CVE-2017-3609    | https://security-tracker.debian.org/tracker/CVE-2017-3609   
                    berkeleydb | CVE-2017-3611    | https://security-tracker.debian.org/tracker/CVE-2017-3611   
                    berkeleydb | CVE-2017-3613    | https://security-tracker.debian.org/tracker/CVE-2017-3613   
                    berkeleydb | CVE-2017-3605    | https://security-tracker.debian.org/tracker/CVE-2017-3605   
                    berkeleydb | CVE-2017-3612    | https://security-tracker.debian.org/tracker/CVE-2017-3612   
                    berkeleydb | CVE-2017-3615    | https://security-tracker.debian.org/tracker/CVE-2017-3615   
                    berkeleydb | CVE-2019-2708    | https://security-tracker.debian.org/tracker/CVE-2019-2708   
                    berkeleydb | CVE-2020-2981    | https://security-tracker.debian.org/tracker/CVE-2020-2981   
           binutils-bare-metal | CVE-2026-90828   | https://security-tracker.debian.org/tracker/CVE-2026-90828  
           binutils-bare-metal | CVE-2026-90803   | https://security-tracker.debian.org/tracker/CVE-2026-90803  
           binutils-bare-metal | CVE-2026-90804   | https://security-tracker.debian.org/tracker/CVE-2026-90804  
           binutils-bare-metal | CVE-2026-90829   | https://security-tracker.debian.org/tracker/CVE-2026-90829  
           binutils-bare-metal | CVE-2026-90801   | https://security-tracker.debian.org/tracker/CVE-2026-90801  
           binutils-bare-metal | CVE-2026-90802   | https://security-tracker.debian.org/tracker/CVE-2026-90802  
           binutils-bare-metal | CVE-2026-90830   | https://security-tracker.debian.org/tracker/CVE-2026-90830  
           binutils-bare-metal | CVE-2026-90831   | https://security-tracker.debian.org/tracker/CVE-2026-90831  
           binutils-bare-metal | CVE-2026-91782   | https://security-tracker.debian.org/tracker/CVE-2026-91782  
           binutils-bare-metal | CVE-2026-91781   | https://security-tracker.debian.org/tracker/CVE-2026-91781  
           binutils-bare-metal | CVE-2026-91779   | https://security-tracker.debian.org/tracker/CVE-2026-91779  
           binutils-bare-metal | CVE-2026-91780   | https://security-tracker.debian.org/tracker/CVE-2026-91780  
                         bison | CVE-2026-56390   | https://security-tracker.debian.org/tracker/CVE-2026-56390  
                         bison | CVE-2026-56389   | https://security-tracker.debian.org/tracker/CVE-2026-56389  
                       bitcoin | CVE-2012-4682    | https://security-tracker.debian.org/tracker/CVE-2012-4682   
                       bitcoin | CVE-2012-4683    | https://security-tracker.debian.org/tracker/CVE-2012-4683   
                       bitcoin | CVE-2012-1909    | https://security-tracker.debian.org/tracker/CVE-2012-1909   
                       bitcoin | CVE-2013-2293    | https://security-tracker.debian.org/tracker/CVE-2013-2293   
                       bitcoin | CVE-2013-2272    | https://security-tracker.debian.org/tracker/CVE-2013-2272   
                       bitcoin | CVE-2013-2273    | https://security-tracker.debian.org/tracker/CVE-2013-2273   
                       bitcoin | CVE-2013-2292    | https://security-tracker.debian.org/tracker/CVE-2013-2292   
                       bitcoin | CVE-2013-3220    | https://security-tracker.debian.org/tracker/CVE-2013-3220   
                         botan | CVE-2026-44378   | https://security-tracker.debian.org/tracker/CVE-2026-44378  
                       busybox | CVE-2026-38755   | https://security-tracker.debian.org/tracker/CVE-2026-38755  
                       busybox | CVE-2026-38754   | https://security-tracker.debian.org/tracker/CVE-2026-38754  
                       busybox | CVE-2026-38753   | https://security-tracker.debian.org/tracker/CVE-2026-38753  
                        bwm-ng | CVE-2023-26129   | https://security-tracker.debian.org/tracker/CVE-2023-26129  
                         cjson | CVE-2026-67216   | https://security-tracker.debian.org/tracker/CVE-2026-67216  
                         cjson | CVE-2026-67217   | https://security-tracker.debian.org/tracker/CVE-2026-67217  
                         cjson | CVE-2026-67215   | https://security-tracker.debian.org/tracker/CVE-2026-67215  
                         cjson | CVE-2026-16554   | https://security-tracker.debian.org/tracker/CVE-2026-16554  
                     coreutils | CVE-2016-2781    | https://security-tracker.debian.org/tracker/CVE-2016-2781   
                          cpio | CVE-2010-4226    | https://security-tracker.debian.org/tracker/CVE-2010-4226   
                          crun | CVE-2026-30892   | https://security-tracker.debian.org/tracker/CVE-2026-30892  
               cryptodev-linux | CVE-2026-28529   | https://security-tracker.debian.org/tracker/CVE-2026-28529  
                      cryptopp | CVE-2023-50981   | https://security-tracker.debian.org/tracker/CVE-2023-50981  
                      cryptopp | CVE-2023-50979   | https://security-tracker.debian.org/tracker/CVE-2023-50979  
                      cryptopp | CVE-2023-50980   | https://security-tracker.debian.org/tracker/CVE-2023-50980  
                          cups | CVE-2026-107885  | https://security-tracker.debian.org/tracker/CVE-2026-107885 
                        docker | CVE-2014-0048    | https://security-tracker.debian.org/tracker/CVE-2014-0048   
                        docker | CVE-2014-8179    | https://security-tracker.debian.org/tracker/CVE-2014-8179   
                        docker | CVE-2014-8178    | https://security-tracker.debian.org/tracker/CVE-2014-8178   
                        docker | CVE-2015-3627    | https://security-tracker.debian.org/tracker/CVE-2015-3627   
                        docker | CVE-2015-3630    | https://security-tracker.debian.org/tracker/CVE-2015-3630   
                        docker | CVE-2015-3631    | https://security-tracker.debian.org/tracker/CVE-2015-3631   
                        docker | CVE-2015-1843    | https://security-tracker.debian.org/tracker/CVE-2015-1843   
                        docker | CVE-2016-3697    | https://security-tracker.debian.org/tracker/CVE-2016-3697   
                        docker | CVE-2017-14992   | https://security-tracker.debian.org/tracker/CVE-2017-14992  
                        docker | CVE-2019-13509   | https://security-tracker.debian.org/tracker/CVE-2019-13509  
                        docker | CVE-2019-15752   | https://security-tracker.debian.org/tracker/CVE-2019-15752  
                        docker | CVE-2019-5736    | https://security-tracker.debian.org/tracker/CVE-2019-5736   
                        docker | CVE-2019-16884   | https://security-tracker.debian.org/tracker/CVE-2019-16884  
                        docker | CVE-2019-13139   | https://security-tracker.debian.org/tracker/CVE-2019-13139  
                        docker | CVE-2020-27534   | https://security-tracker.debian.org/tracker/CVE-2020-27534  
                        docker | CVE-2021-33183   | https://security-tracker.debian.org/tracker/CVE-2021-33183  
                        docker | CVE-2021-21284   | https://security-tracker.debian.org/tracker/CVE-2021-21284  
                        docker | CVE-2021-21285   | https://security-tracker.debian.org/tracker/CVE-2021-21285  
                        docker | CVE-2021-3162    | https://security-tracker.debian.org/tracker/CVE-2021-3162   
                        docker | CVE-2022-25365   | https://security-tracker.debian.org/tracker/CVE-2022-25365  
                      easy-rsa | CVE-2024-13454   | https://security-tracker.debian.org/tracker/CVE-2024-13454  
                          edk2 | CVE-2014-8271    | https://security-tracker.debian.org/tracker/CVE-2014-8271   
                         emlog | CVE-2021-44584   | https://security-tracker.debian.org/tracker/CVE-2021-44584  
                         emlog | CVE-2022-1526    | https://security-tracker.debian.org/tracker/CVE-2022-1526   
                         emlog | CVE-2022-3968    | https://security-tracker.debian.org/tracker/CVE-2022-3968   
                         emlog | CVE-2023-43291   | https://security-tracker.debian.org/tracker/CVE-2023-43291  
                         emlog | CVE-2024-12842   | https://security-tracker.debian.org/tracker/CVE-2024-12842  
                         emlog | CVE-2024-12846   | https://security-tracker.debian.org/tracker/CVE-2024-12846  
                         emlog | CVE-2024-12843   | https://security-tracker.debian.org/tracker/CVE-2024-12843  
                         emlog | CVE-2024-12841   | https://security-tracker.debian.org/tracker/CVE-2024-12841  
                         emlog | CVE-2024-12845   | https://security-tracker.debian.org/tracker/CVE-2024-12845  
                         emlog | CVE-2024-12844   | https://security-tracker.debian.org/tracker/CVE-2024-12844  
                         emlog | CVE-2024-46540   | https://security-tracker.debian.org/tracker/CVE-2024-46540  
                         emlog | CVE-2024-50655   | https://security-tracker.debian.org/tracker/CVE-2024-50655  
                         emlog | CVE-2025-53926   | https://security-tracker.debian.org/tracker/CVE-2025-53926  
                         emlog | CVE-2025-53923   | https://security-tracker.debian.org/tracker/CVE-2025-53923  
                         emlog | CVE-2025-53924   | https://security-tracker.debian.org/tracker/CVE-2025-53924  
                         emlog | CVE-2025-53925   | https://security-tracker.debian.org/tracker/CVE-2025-53925  
                         emlog | CVE-2025-61930   | https://security-tracker.debian.org/tracker/CVE-2025-61930  
                         emlog | CVE-2025-61769   | https://security-tracker.debian.org/tracker/CVE-2025-61769  
                         emlog | CVE-2025-47787   | https://security-tracker.debian.org/tracker/CVE-2025-47787  
                         emlog | CVE-2025-47785   | https://security-tracker.debian.org/tracker/CVE-2025-47785  
                         emlog | CVE-2025-47784   | https://security-tracker.debian.org/tracker/CVE-2025-47784  
                         emlog | CVE-2025-61597   | https://security-tracker.debian.org/tracker/CVE-2025-61597  
                         emlog | CVE-2025-61599   | https://security-tracker.debian.org/tracker/CVE-2025-61599  
                         emlog | CVE-2025-30372   | https://security-tracker.debian.org/tracker/CVE-2025-30372  
                         emlog | CVE-2025-9296    | https://security-tracker.debian.org/tracker/CVE-2025-9296   
                         emlog | CVE-2025-5886    | https://security-tracker.debian.org/tracker/CVE-2025-5886   
                         emlog | CVE-2026-22799   | https://security-tracker.debian.org/tracker/CVE-2026-22799  
                         emlog | CVE-2026-34229   | https://security-tracker.debian.org/tracker/CVE-2026-34229  
                         emlog | CVE-2026-34228   | https://security-tracker.debian.org/tracker/CVE-2026-34228  
                         emlog | CVE-2026-34607   | https://security-tracker.debian.org/tracker/CVE-2026-34607  
                         emlog | CVE-2026-21433   | https://security-tracker.debian.org/tracker/CVE-2026-21433  
                         emlog | CVE-2026-31954   | https://security-tracker.debian.org/tracker/CVE-2026-31954  
                         emlog | CVE-2026-34788   | https://security-tracker.debian.org/tracker/CVE-2026-34788  
                         emlog | CVE-2026-34787   | https://security-tracker.debian.org/tracker/CVE-2026-34787  
                        erlang | CVE-2026-48860   | https://security-tracker.debian.org/tracker/CVE-2026-48860  
                        erlang | CVE-2026-48856   | https://security-tracker.debian.org/tracker/CVE-2026-48856  
                        erlang | CVE-2026-48858   | https://security-tracker.debian.org/tracker/CVE-2026-48858  
                        erlang | CVE-2026-48855   | https://security-tracker.debian.org/tracker/CVE-2026-48855  
                        erlang | CVE-2026-42792   | https://security-tracker.debian.org/tracker/CVE-2026-42792  
                        erlang | CVE-2026-53422   | https://security-tracker.debian.org/tracker/CVE-2026-53422  
                        erlang | CVE-2026-55952   | https://security-tracker.debian.org/tracker/CVE-2026-55952  
                        erlang | CVE-2026-55950   | https://security-tracker.debian.org/tracker/CVE-2026-55950  
                        erlang | CVE-2026-55953   | https://security-tracker.debian.org/tracker/CVE-2026-55953  
                        erlang | CVE-2026-49760   | https://security-tracker.debian.org/tracker/CVE-2026-49760  
                        erlang | CVE-2026-49759   | https://security-tracker.debian.org/tracker/CVE-2026-49759  
                        erlang | CVE-2026-58227   | https://security-tracker.debian.org/tracker/CVE-2026-58227  
                        erlang | CVE-2026-55737   | https://security-tracker.debian.org/tracker/CVE-2026-55737  
                        erlang | CVE-2026-54887   | https://security-tracker.debian.org/tracker/CVE-2026-54887  
                        erlang | CVE-2026-54886   | https://security-tracker.debian.org/tracker/CVE-2026-54886  
                        erlang | CVE-2026-54891   | https://security-tracker.debian.org/tracker/CVE-2026-54891  
                        erlang | CVE-2026-59251   | https://security-tracker.debian.org/tracker/CVE-2026-59251  
                        ffmpeg | CVE-2025-25469   | https://security-tracker.debian.org/tracker/CVE-2025-25469  
                        ffmpeg | CVE-2025-25468   | https://security-tracker.debian.org/tracker/CVE-2025-25468  
                       flannel | CVE-2026-32241   | https://security-tracker.debian.org/tracker/CVE-2026-32241  
                       freerdp | CVE-2026-55648   | https://security-tracker.debian.org/tracker/CVE-2026-55648  
                       freerdp | CVE-2026-137077  | https://security-tracker.debian.org/tracker/CVE-2026-137077 
                       freerdp | CVE-2026-27951   | https://security-tracker.debian.org/tracker/CVE-2026-27951  
                       freerdp | CVE-2026-27950   | https://security-tracker.debian.org/tracker/CVE-2026-27950  
                       freerdp | CVE-2026-91962   | https://security-tracker.debian.org/tracker/CVE-2026-91962  
                       freerdp | CVE-2026-91960   | https://security-tracker.debian.org/tracker/CVE-2026-91960  
                       freerdp | CVE-2026-91954   | https://security-tracker.debian.org/tracker/CVE-2026-91954  
                       freerdp | CVE-2026-91961   | https://security-tracker.debian.org/tracker/CVE-2026-91961  
                       freerdp | CVE-2026-91946   | https://security-tracker.debian.org/tracker/CVE-2026-91946  
                       freerdp | CVE-2026-91947   | https://security-tracker.debian.org/tracker/CVE-2026-91947  
                       freerdp | CVE-2026-91957   | https://security-tracker.debian.org/tracker/CVE-2026-91957  
                       freerdp | CVE-2026-91959   | https://security-tracker.debian.org/tracker/CVE-2026-91959  
                       freerdp | CVE-2026-91956   | https://security-tracker.debian.org/tracker/CVE-2026-91956  
                       freerdp | CVE-2026-91955   | https://security-tracker.debian.org/tracker/CVE-2026-91955  
                       freerdp | CVE-2026-91950   | https://security-tracker.debian.org/tracker/CVE-2026-91950  
                       freerdp | CVE-2026-91964   | https://security-tracker.debian.org/tracker/CVE-2026-91964  
                       freerdp | CVE-2026-91963   | https://security-tracker.debian.org/tracker/CVE-2026-91963  
                       freerdp | CVE-2026-91953   | https://security-tracker.debian.org/tracker/CVE-2026-91953  
                       freerdp | CVE-2026-22854   | https://security-tracker.debian.org/tracker/CVE-2026-22854  
                       freerdp | CVE-2026-22851   | https://security-tracker.debian.org/tracker/CVE-2026-22851  
                       freerdp | CVE-2026-22859   | https://security-tracker.debian.org/tracker/CVE-2026-22859  
                       freerdp | CVE-2026-22857   | https://security-tracker.debian.org/tracker/CVE-2026-22857  
                       freerdp | CVE-2026-22858   | https://security-tracker.debian.org/tracker/CVE-2026-22858  
                       freerdp | CVE-2026-22853   | https://security-tracker.debian.org/tracker/CVE-2026-22853  
                       freerdp | CVE-2026-22855   | https://security-tracker.debian.org/tracker/CVE-2026-22855  
                       freerdp | CVE-2026-22856   | https://security-tracker.debian.org/tracker/CVE-2026-22856  
                       freerdp | CVE-2026-22852   | https://security-tracker.debian.org/tracker/CVE-2026-22852  
                       freerdp | CVE-2026-145068  | https://security-tracker.debian.org/tracker/CVE-2026-145068 
                       freerdp | CVE-2026-145044  | https://security-tracker.debian.org/tracker/CVE-2026-145044 
                       freerdp | CVE-2026-145087  | https://security-tracker.debian.org/tracker/CVE-2026-145087 
                       freerdp | CVE-2026-145046  | https://security-tracker.debian.org/tracker/CVE-2026-145046 
                       freerdp | CVE-2026-145084  | https://security-tracker.debian.org/tracker/CVE-2026-145084 
                       freerdp | CVE-2026-145090  | https://security-tracker.debian.org/tracker/CVE-2026-145090 
                       freerdp | CVE-2026-145027  | https://security-tracker.debian.org/tracker/CVE-2026-145027 
                       freerdp | CVE-2026-109677  | https://security-tracker.debian.org/tracker/CVE-2026-109677 
                       freerdp | CVE-2026-137454  | https://security-tracker.debian.org/tracker/CVE-2026-137454 
                       freerdp | CVE-2026-137456  | https://security-tracker.debian.org/tracker/CVE-2026-137456 
                       freerdp | CVE-2026-137452  | https://security-tracker.debian.org/tracker/CVE-2026-137452 
                       freerdp | CVE-2026-137462  | https://security-tracker.debian.org/tracker/CVE-2026-137462 
                       freerdp | CVE-2026-137455  | https://security-tracker.debian.org/tracker/CVE-2026-137455 
                       freerdp | CVE-2026-137453  | https://security-tracker.debian.org/tracker/CVE-2026-137453 
                       freerdp | CVE-2026-137459  | https://security-tracker.debian.org/tracker/CVE-2026-137459 
                       freerdp | CVE-2026-68579   | https://security-tracker.debian.org/tracker/CVE-2026-68579  
                       freerdp | CVE-2026-68580   | https://security-tracker.debian.org/tracker/CVE-2026-68580  
                       freerdp | CVE-2026-110832  | https://security-tracker.debian.org/tracker/CVE-2026-110832 
                       freerdp | CVE-2026-110837  | https://security-tracker.debian.org/tracker/CVE-2026-110837 
                       freerdp | CVE-2026-110834  | https://security-tracker.debian.org/tracker/CVE-2026-110834 
                       freerdp | CVE-2026-110830  | https://security-tracker.debian.org/tracker/CVE-2026-110830 
                       freerdp | CVE-2026-67288   | https://security-tracker.debian.org/tracker/CVE-2026-67288  
                       freerdp | CVE-2026-67290   | https://security-tracker.debian.org/tracker/CVE-2026-67290  
                       freerdp | CVE-2026-67294   | https://security-tracker.debian.org/tracker/CVE-2026-67294  
                       freerdp | CVE-2026-67289   | https://security-tracker.debian.org/tracker/CVE-2026-67289  
                       freerdp | CVE-2026-67293   | https://security-tracker.debian.org/tracker/CVE-2026-67293  
                       freerdp | CVE-2026-67296   | https://security-tracker.debian.org/tracker/CVE-2026-67296  
                       freerdp | CVE-2026-67295   | https://security-tracker.debian.org/tracker/CVE-2026-67295  
                       freerdp | CVE-2026-67299   | https://security-tracker.debian.org/tracker/CVE-2026-67299  
                       freerdp | CVE-2026-67298   | https://security-tracker.debian.org/tracker/CVE-2026-67298  
                       freerdp | CVE-2026-67291   | https://security-tracker.debian.org/tracker/CVE-2026-67291  
                       freerdp | CVE-2026-67297   | https://security-tracker.debian.org/tracker/CVE-2026-67297  
                       freerdp | CVE-2026-67292   | https://security-tracker.debian.org/tracker/CVE-2026-67292  
                       freerdp | CVE-2026-29775   | https://security-tracker.debian.org/tracker/CVE-2026-29775  
                       freerdp | CVE-2026-29776   | https://security-tracker.debian.org/tracker/CVE-2026-29776  
                       freerdp | CVE-2026-29774   | https://security-tracker.debian.org/tracker/CVE-2026-29774  
                       freerdp | CVE-2026-64624   | https://security-tracker.debian.org/tracker/CVE-2026-64624  
                       freerdp | CVE-2026-64620   | https://security-tracker.debian.org/tracker/CVE-2026-64620  
                       freerdp | CVE-2026-31897   | https://security-tracker.debian.org/tracker/CVE-2026-31897  
                       freerdp | CVE-2026-31885   | https://security-tracker.debian.org/tracker/CVE-2026-31885  
                       freerdp | CVE-2026-31883   | https://security-tracker.debian.org/tracker/CVE-2026-31883  
                       freerdp | CVE-2026-31806   | https://security-tracker.debian.org/tracker/CVE-2026-31806  
                       freerdp | CVE-2026-31884   | https://security-tracker.debian.org/tracker/CVE-2026-31884  
                       freerdp | CVE-2026-27015   | https://security-tracker.debian.org/tracker/CVE-2026-27015  
                       freerdp | CVE-2026-33995   | https://security-tracker.debian.org/tracker/CVE-2026-33995  
                       freerdp | CVE-2026-33986   | https://security-tracker.debian.org/tracker/CVE-2026-33986  
                       freerdp | CVE-2026-33983   | https://security-tracker.debian.org/tracker/CVE-2026-33983  
                       freerdp | CVE-2026-33985   | https://security-tracker.debian.org/tracker/CVE-2026-33985  
                       freerdp | CVE-2026-33987   | https://security-tracker.debian.org/tracker/CVE-2026-33987  
                       freerdp | CVE-2026-33977   | https://security-tracker.debian.org/tracker/CVE-2026-33977  
                       freerdp | CVE-2026-33984   | https://security-tracker.debian.org/tracker/CVE-2026-33984  
                       freerdp | CVE-2026-33952   | https://security-tracker.debian.org/tracker/CVE-2026-33952  
                       freerdp | CVE-2026-33982   | https://security-tracker.debian.org/tracker/CVE-2026-33982  
                       freerdp | CVE-2026-40254   | https://security-tracker.debian.org/tracker/CVE-2026-40254  
                       freerdp | CVE-2026-55191   | https://security-tracker.debian.org/tracker/CVE-2026-55191  
                       freerdp | CVE-2026-55192   | https://security-tracker.debian.org/tracker/CVE-2026-55192  
                       freerdp | CVE-2026-55193   | https://security-tracker.debian.org/tracker/CVE-2026-55193  
                       freerdp | CVE-2026-55194   | https://security-tracker.debian.org/tracker/CVE-2026-55194  
                       freerdp | CVE-2026-26271   | https://security-tracker.debian.org/tracker/CVE-2026-26271  
                       freerdp | CVE-2026-24491   | https://security-tracker.debian.org/tracker/CVE-2026-24491  
                       freerdp | CVE-2026-57157   | https://security-tracker.debian.org/tracker/CVE-2026-57157  
                       freerdp | CVE-2026-57156   | https://security-tracker.debian.org/tracker/CVE-2026-57156  
                       freerdp | CVE-2026-40033   | https://security-tracker.debian.org/tracker/CVE-2026-40033  
                       freerdp | CVE-2026-26986   | https://security-tracker.debian.org/tracker/CVE-2026-26986  
                       freerdp | CVE-2026-26965   | https://security-tracker.debian.org/tracker/CVE-2026-26965  
                       freerdp | CVE-2026-26955   | https://security-tracker.debian.org/tracker/CVE-2026-26955  
                       freerdp | CVE-2026-121411  | https://security-tracker.debian.org/tracker/CVE-2026-121411 
                       freerdp | CVE-2026-121406  | https://security-tracker.debian.org/tracker/CVE-2026-121406 
                       freerdp | CVE-2026-121407  | https://security-tracker.debian.org/tracker/CVE-2026-121407 
                       freerdp | CVE-2026-121408  | https://security-tracker.debian.org/tracker/CVE-2026-121408 
                       freerdp | CVE-2026-121409  | https://security-tracker.debian.org/tracker/CVE-2026-121409 
                       freerdp | CVE-2026-121403  | https://security-tracker.debian.org/tracker/CVE-2026-121403 
                       freerdp | CVE-2026-121405  | https://security-tracker.debian.org/tracker/CVE-2026-121405 
                       freerdp | CVE-2026-121404  | https://security-tracker.debian.org/tracker/CVE-2026-121404 
                       freerdp | CVE-2026-121401  | https://security-tracker.debian.org/tracker/CVE-2026-121401 
                       freerdp | CVE-2026-121402  | https://security-tracker.debian.org/tracker/CVE-2026-121402 
                       freerdp | CVE-2026-121410  | https://security-tracker.debian.org/tracker/CVE-2026-121410 
                       freerdp | CVE-2026-121400  | https://security-tracker.debian.org/tracker/CVE-2026-121400 
                       freerdp | CVE-2026-56297   | https://security-tracker.debian.org/tracker/CVE-2026-56297  
                       freerdp | CVE-2026-24677   | https://security-tracker.debian.org/tracker/CVE-2026-24677  
                       freerdp | CVE-2026-24678   | https://security-tracker.debian.org/tracker/CVE-2026-24678  
                       freerdp | CVE-2026-24680   | https://security-tracker.debian.org/tracker/CVE-2026-24680  
                       freerdp | CVE-2026-45700   | https://security-tracker.debian.org/tracker/CVE-2026-45700  
                       freerdp | CVE-2026-111373  | https://security-tracker.debian.org/tracker/CVE-2026-111373 
                       freerdp | CVE-2026-111382  | https://security-tracker.debian.org/tracker/CVE-2026-111382 
                       freerdp | CVE-2026-111381  | https://security-tracker.debian.org/tracker/CVE-2026-111381 
                       freerdp | CVE-2026-111379  | https://security-tracker.debian.org/tracker/CVE-2026-111379 
                       freerdp | CVE-2026-111377  | https://security-tracker.debian.org/tracker/CVE-2026-111377 
                       freerdp | CVE-2026-67306   | https://security-tracker.debian.org/tracker/CVE-2026-67306  
                       freerdp | CVE-2026-67303   | https://security-tracker.debian.org/tracker/CVE-2026-67303  
                       freerdp | CVE-2026-67301   | https://security-tracker.debian.org/tracker/CVE-2026-67301  
                       freerdp | CVE-2026-67304   | https://security-tracker.debian.org/tracker/CVE-2026-67304  
                       freerdp | CVE-2026-67300   | https://security-tracker.debian.org/tracker/CVE-2026-67300  
                       freerdp | CVE-2026-67305   | https://security-tracker.debian.org/tracker/CVE-2026-67305  
                       freerdp | CVE-2026-67302   | https://security-tracker.debian.org/tracker/CVE-2026-67302  
                       freerdp | CVE-2026-125394  | https://security-tracker.debian.org/tracker/CVE-2026-125394 
                       freerdp | CVE-2026-109247  | https://security-tracker.debian.org/tracker/CVE-2026-109247 
                       freerdp | CVE-2026-109254  | https://security-tracker.debian.org/tracker/CVE-2026-109254 
                       freerdp | CVE-2026-109242  | https://security-tracker.debian.org/tracker/CVE-2026-109242 
                       freerdp | CVE-2026-109241  | https://security-tracker.debian.org/tracker/CVE-2026-109241 
                       freerdp | CVE-2026-109244  | https://security-tracker.debian.org/tracker/CVE-2026-109244 
                       freerdp | CVE-2026-109251  | https://security-tracker.debian.org/tracker/CVE-2026-109251 
                       freerdp | CVE-2026-109246  | https://security-tracker.debian.org/tracker/CVE-2026-109246 
                       freerdp | CVE-2026-85090   | https://security-tracker.debian.org/tracker/CVE-2026-85090  
                       freerdp | CVE-2026-55827   | https://security-tracker.debian.org/tracker/CVE-2026-55827  
                       freerdp | CVE-2026-23883   | https://security-tracker.debian.org/tracker/CVE-2026-23883  
                       freerdp | CVE-2026-23884   | https://security-tracker.debian.org/tracker/CVE-2026-23884  
                       freerdp | CVE-2026-114047  | https://security-tracker.debian.org/tracker/CVE-2026-114047 
                       freerdp | CVE-2026-114043  | https://security-tracker.debian.org/tracker/CVE-2026-114043 
                       freerdp | CVE-2026-114044  | https://security-tracker.debian.org/tracker/CVE-2026-114044 
                       freerdp | CVE-2026-114045  | https://security-tracker.debian.org/tracker/CVE-2026-114045 
                       freerdp | CVE-2026-44422   | https://security-tracker.debian.org/tracker/CVE-2026-44422  
                       freerdp | CVE-2026-44420   | https://security-tracker.debian.org/tracker/CVE-2026-44420  
                       freerdp | CVE-2026-44421   | https://security-tracker.debian.org/tracker/CVE-2026-44421  
                       freerdp | CVE-2026-23732   | https://security-tracker.debian.org/tracker/CVE-2026-23732  
                       freerdp | CVE-2026-121386  | https://security-tracker.debian.org/tracker/CVE-2026-121386 
                       freerdp | CVE-2026-121392  | https://security-tracker.debian.org/tracker/CVE-2026-121392 
                       freerdp | CVE-2026-121387  | https://security-tracker.debian.org/tracker/CVE-2026-121387 
                       freerdp | CVE-2026-121399  | https://security-tracker.debian.org/tracker/CVE-2026-121399 
                       freerdp | CVE-2026-121397  | https://security-tracker.debian.org/tracker/CVE-2026-121397 
                       freerdp | CVE-2026-121398  | https://security-tracker.debian.org/tracker/CVE-2026-121398 
                       freerdp | CVE-2026-73242   | https://security-tracker.debian.org/tracker/CVE-2026-73242  
                       freerdp | CVE-2026-73241   | https://security-tracker.debian.org/tracker/CVE-2026-73241  
                       freerdp | CVE-2026-109941  | https://security-tracker.debian.org/tracker/CVE-2026-109941 
                       freerdp | CVE-2026-109942  | https://security-tracker.debian.org/tracker/CVE-2026-109942 
                       freerdp | CVE-2026-63633   | https://security-tracker.debian.org/tracker/CVE-2026-63633  
                       freerdp | CVE-2026-63652   | https://security-tracker.debian.org/tracker/CVE-2026-63652  
                       freerdp | CVE-2026-63117   | https://security-tracker.debian.org/tracker/CVE-2026-63117  
                       freerdp | CVE-2026-134763  | https://security-tracker.debian.org/tracker/CVE-2026-134763 
                       freerdp | CVE-2026-66401   | https://security-tracker.debian.org/tracker/CVE-2026-66401  
                       freerdp | CVE-2026-66402   | https://security-tracker.debian.org/tracker/CVE-2026-66402  
                       freerdp | CVE-2026-55564   | https://security-tracker.debian.org/tracker/CVE-2026-55564  
                       freerdp | CVE-2026-25959   | https://security-tracker.debian.org/tracker/CVE-2026-25959  
                       freerdp | CVE-2026-25954   | https://security-tracker.debian.org/tracker/CVE-2026-25954  
                       freerdp | CVE-2026-25952   | https://security-tracker.debian.org/tracker/CVE-2026-25952  
                       freerdp | CVE-2026-25942   | https://security-tracker.debian.org/tracker/CVE-2026-25942  
                       freerdp | CVE-2026-25955   | https://security-tracker.debian.org/tracker/CVE-2026-25955  
                       freerdp | CVE-2026-25997   | https://security-tracker.debian.org/tracker/CVE-2026-25997  
                       freerdp | CVE-2026-25953   | https://security-tracker.debian.org/tracker/CVE-2026-25953  
                       freerdp | CVE-2026-121963  | https://security-tracker.debian.org/tracker/CVE-2026-121963 
                       freerdp | CVE-2026-121955  | https://security-tracker.debian.org/tracker/CVE-2026-121955 
                       freerdp | CVE-2026-121950  | https://security-tracker.debian.org/tracker/CVE-2026-121950 
                       freerdp | CVE-2026-121957  | https://security-tracker.debian.org/tracker/CVE-2026-121957 
                       freerdp | CVE-2026-121964  | https://security-tracker.debian.org/tracker/CVE-2026-121964 
                       freerdp | CVE-2026-121956  | https://security-tracker.debian.org/tracker/CVE-2026-121956 
                       freerdp | CVE-2026-121959  | https://security-tracker.debian.org/tracker/CVE-2026-121959 
                       freerdp | CVE-2026-121961  | https://security-tracker.debian.org/tracker/CVE-2026-121961 
                       freerdp | CVE-2026-121958  | https://security-tracker.debian.org/tracker/CVE-2026-121958 
                       freerdp | CVE-2026-121962  | https://security-tracker.debian.org/tracker/CVE-2026-121962 
                       freerdp | CVE-2026-121952  | https://security-tracker.debian.org/tracker/CVE-2026-121952 
                       freerdp | CVE-2026-121953  | https://security-tracker.debian.org/tracker/CVE-2026-121953 
                       freerdp | CVE-2026-121954  | https://security-tracker.debian.org/tracker/CVE-2026-121954 
                       freerdp | CVE-2026-121960  | https://security-tracker.debian.org/tracker/CVE-2026-121960 
                gcc-bare-metal | CVE-2023-4039    | https://security-tracker.debian.org/tracker/CVE-2023-4039   
                          gdal | CVE-2026-49014   | https://security-tracker.debian.org/tracker/CVE-2026-49014  
                          gdal | CVE-2026-8088    | https://security-tracker.debian.org/tracker/CVE-2026-8088   
                          gdal | CVE-2026-8087    | https://security-tracker.debian.org/tracker/CVE-2026-8087   
                          gdal | CVE-2026-8084    | https://security-tracker.debian.org/tracker/CVE-2026-8084   
                          gdal | CVE-2026-8086    | https://security-tracker.debian.org/tracker/CVE-2026-8086   
                          gdal | CVE-2026-8212    | https://security-tracker.debian.org/tracker/CVE-2026-8212   
                          gdal | CVE-2026-8213    | https://security-tracker.debian.org/tracker/CVE-2026-8213   
                    gdk-pixbuf | CVE-2026-5201    | https://security-tracker.debian.org/tracker/CVE-2026-5201   
                         glibc | CVE-2026-5435    | https://security-tracker.debian.org/tracker/CVE-2026-5435   
                         glibc | CVE-2026-6238    | https://security-tracker.debian.org/tracker/CVE-2026-6238   
                         gnupg | CVE-2006-3082    | https://security-tracker.debian.org/tracker/CVE-2006-3082   
                         gnupg | CVE-2011-2207    | https://security-tracker.debian.org/tracker/CVE-2011-2207   
                         gnupg | CVE-2015-1606    | https://security-tracker.debian.org/tracker/CVE-2015-1606   
                         gnupg | CVE-2018-12020   | https://security-tracker.debian.org/tracker/CVE-2018-12020  
                         gnupg | CVE-2019-13050   | https://security-tracker.debian.org/tracker/CVE-2019-13050  
                         gnupg | CVE-2019-14855   | https://security-tracker.debian.org/tracker/CVE-2019-14855  
                         gnupg | CVE-2022-34903   | https://security-tracker.debian.org/tracker/CVE-2022-34903  
                         gnupg | CVE-2025-30258   | https://security-tracker.debian.org/tracker/CVE-2025-30258  
                         gnupg | CVE-2025-68973   | https://security-tracker.debian.org/tracker/CVE-2025-68973  
                         gnupg | CVE-2025-68972   | https://security-tracker.debian.org/tracker/CVE-2025-68972  
                         hplip | CVE-2025-43023   | https://security-tracker.debian.org/tracker/CVE-2025-43023  
                         hplip | CVE-2026-91101   | https://security-tracker.debian.org/tracker/CVE-2026-91101  
                         hplip | CVE-2026-91102   | https://security-tracker.debian.org/tracker/CVE-2026-91102  
                         hplip | CVE-2026-91105   | https://security-tracker.debian.org/tracker/CVE-2026-91105  
                         hplip | CVE-2026-91106   | https://security-tracker.debian.org/tracker/CVE-2026-91106  
                         hplip | CVE-2026-91103   | https://security-tracker.debian.org/tracker/CVE-2026-91103  
                         hplip | CVE-2026-91104   | https://security-tracker.debian.org/tracker/CVE-2026-91104  
                         hplip | CVE-2026-91100   | https://security-tracker.debian.org/tracker/CVE-2026-91100  
                         hplip | CVE-2026-91099   | https://security-tracker.debian.org/tracker/CVE-2026-91099  
                         hplip | CVE-2026-91098   | https://security-tracker.debian.org/tracker/CVE-2026-91098  
                         hplip | CVE-2026-91097   | https://security-tracker.debian.org/tracker/CVE-2026-91097  
                         hplip | CVE-2026-8632    | https://security-tracker.debian.org/tracker/CVE-2026-8632   
                         hplip | CVE-2026-8631    | https://security-tracker.debian.org/tracker/CVE-2026-8631   
                   imagemagick | CVE-2017-5506    | https://security-tracker.debian.org/tracker/CVE-2017-5506   
                         jhead | CVE-2025-44906   | https://security-tracker.debian.org/tracker/CVE-2025-44906  
                        libidn | CVE-2026-57053   | https://security-tracker.debian.org/tracker/CVE-2026-57053  
                       libkrb5 | CVE-2026-40355   | https://security-tracker.debian.org/tracker/CVE-2026-40355  
                       libkrb5 | CVE-2026-40356   | https://security-tracker.debian.org/tracker/CVE-2026-40356  
                        libmad | CVE-2018-7263    | https://security-tracker.debian.org/tracker/CVE-2018-7263   
                      libpjsip | CVE-2026-57163   | https://security-tracker.debian.org/tracker/CVE-2026-57163  
                      libpjsip | CVE-2026-57162   | https://security-tracker.debian.org/tracker/CVE-2026-57162  
                      libpjsip | CVE-2026-57160   | https://security-tracker.debian.org/tracker/CVE-2026-57160  
                      libpjsip | CVE-2026-57164   | https://security-tracker.debian.org/tracker/CVE-2026-57164  
                      libpjsip | CVE-2026-57161   | https://security-tracker.debian.org/tracker/CVE-2026-57161  
                      libpjsip | CVE-2026-57166   | https://security-tracker.debian.org/tracker/CVE-2026-57166  
                      libpjsip | CVE-2026-57159   | https://security-tracker.debian.org/tracker/CVE-2026-57159  
                      libpjsip | CVE-2026-57165   | https://security-tracker.debian.org/tracker/CVE-2026-57165  
                      libpjsip | CVE-2026-84975   | https://security-tracker.debian.org/tracker/CVE-2026-84975  
                      libpjsip | CVE-2026-77396   | https://security-tracker.debian.org/tracker/CVE-2026-77396  
                      libplist | CVE-2017-5834    | https://security-tracker.debian.org/tracker/CVE-2017-5834   
                      libplist | CVE-2017-5836    | https://security-tracker.debian.org/tracker/CVE-2017-5836   
                      libplist | CVE-2017-5835    | https://security-tracker.debian.org/tracker/CVE-2017-5835   
                        libraw | CVE-2026-5342    | https://security-tracker.debian.org/tracker/CVE-2026-5342   
                        libraw | CVE-2026-5318    | https://security-tracker.debian.org/tracker/CVE-2026-5318   
                    libsndfile | CVE-2024-50613   | https://security-tracker.debian.org/tracker/CVE-2024-50613  
                    libsndfile | CVE-2025-52194   | https://security-tracker.debian.org/tracker/CVE-2025-52194  
                    libsndfile | CVE-2025-56226   | https://security-tracker.debian.org/tracker/CVE-2025-56226  
                    libsndfile | CVE-2026-37555   | https://security-tracker.debian.org/tracker/CVE-2026-37555  
                       libsolv | CVE-2026-9150    | https://security-tracker.debian.org/tracker/CVE-2026-9150   
                       libsolv | CVE-2026-9149    | https://security-tracker.debian.org/tracker/CVE-2026-9149   
                       libsoup | CVE-2026-102560  | https://security-tracker.debian.org/tracker/CVE-2026-102560 
                       libsoup | CVE-2026-102558  | https://security-tracker.debian.org/tracker/CVE-2026-102558 
                       libsoup | CVE-2026-102555  | https://security-tracker.debian.org/tracker/CVE-2026-102555 
                       libsoup | CVE-2026-102556  | https://security-tracker.debian.org/tracker/CVE-2026-102556 
                       libsoup | CVE-2026-102559  | https://security-tracker.debian.org/tracker/CVE-2026-102559 
                       libsoup | CVE-2026-102557  | https://security-tracker.debian.org/tracker/CVE-2026-102557 
                       libssh2 | CVE-2026-58051   | https://security-tracker.debian.org/tracker/CVE-2026-58051  
                       libssh2 | CVE-2026-58050   | https://security-tracker.debian.org/tracker/CVE-2026-58050  
                    libtorrent | CVE-2016-5301    | https://security-tracker.debian.org/tracker/CVE-2016-5301   
                        libucl | CVE-2025-6499    | https://security-tracker.debian.org/tracker/CVE-2025-6499   
                        libucl | CVE-2026-0708    | https://security-tracker.debian.org/tracker/CVE-2026-0708   
                       libvips | CVE-2026-35590   | https://security-tracker.debian.org/tracker/CVE-2026-35590  
                       libvips | CVE-2026-35591   | https://security-tracker.debian.org/tracker/CVE-2026-35591  
                       libvips | CVE-2026-3146    | https://security-tracker.debian.org/tracker/CVE-2026-3146   
                       libvips | CVE-2026-3147    | https://security-tracker.debian.org/tracker/CVE-2026-3147   
                       libvips | CVE-2026-3145    | https://security-tracker.debian.org/tracker/CVE-2026-3145   
                       libvips | CVE-2026-33328   | https://security-tracker.debian.org/tracker/CVE-2026-33328  
                       libvips | CVE-2026-33327   | https://security-tracker.debian.org/tracker/CVE-2026-33327  
                       libvips | CVE-2026-2913    | https://security-tracker.debian.org/tracker/CVE-2026-2913   
                       libvirt | CVE-2024-2496    | https://security-tracker.debian.org/tracker/CVE-2024-2496   
                     llama-cpp | CVE-2026-107183  | https://security-tracker.debian.org/tracker/CVE-2026-107183 
                     llama-cpp | CVE-2026-119052  | https://security-tracker.debian.org/tracker/CVE-2026-119052 
                         lrzip | CVE-2025-9396    | https://security-tracker.debian.org/tracker/CVE-2025-9396   
                         lrzip | CVE-2025-15570   | https://security-tracker.debian.org/tracker/CVE-2025-15570  
                         lrzip | CVE-2025-15571   | https://security-tracker.debian.org/tracker/CVE-2025-15571  
                           lua | CVE-2014-5461    | https://security-tracker.debian.org/tracker/CVE-2014-5461   
                           lua | CVE-2021-43519   | https://security-tracker.debian.org/tracker/CVE-2021-43519  
                           lxc | CVE-2026-39402   | https://security-tracker.debian.org/tracker/CVE-2026-39402  
                       mariadb | CVE-2026-97380   | https://security-tracker.debian.org/tracker/CVE-2026-97380  
                       mariadb | CVE-2026-92262   | https://security-tracker.debian.org/tracker/CVE-2026-92262  
                       mariadb | CVE-2026-85745   | https://security-tracker.debian.org/tracker/CVE-2026-85745  
                       mariadb | CVE-2026-85746   | https://security-tracker.debian.org/tracker/CVE-2026-85746  
                       mariadb | CVE-2026-85985   | https://security-tracker.debian.org/tracker/CVE-2026-85985  
                       mariadb | CVE-2026-86047   | https://security-tracker.debian.org/tracker/CVE-2026-86047  
                       mariadb | CVE-2026-107822  | https://security-tracker.debian.org/tracker/CVE-2026-107822 
                       mariadb | CVE-2026-107823  | https://security-tracker.debian.org/tracker/CVE-2026-107823 
                       mariadb | CVE-2026-107814  | https://security-tracker.debian.org/tracker/CVE-2026-107814 
                       mariadb | CVE-2026-107816  | https://security-tracker.debian.org/tracker/CVE-2026-107816 
                       mariadb | CVE-2026-107818  | https://security-tracker.debian.org/tracker/CVE-2026-107818 
                       mariadb | CVE-2026-107817  | https://security-tracker.debian.org/tracker/CVE-2026-107817 
                       mariadb | CVE-2026-107815  | https://security-tracker.debian.org/tracker/CVE-2026-107815 
                       mariadb | CVE-2026-107821  | https://security-tracker.debian.org/tracker/CVE-2026-107821 
                      minetest | CVE-2026-41196   | https://security-tracker.debian.org/tracker/CVE-2026-41196  
                      minidlna | CVE-2023-47430   | https://security-tracker.debian.org/tracker/CVE-2023-47430  
                  modsecurity2 | CVE-2026-52747   | https://security-tracker.debian.org/tracker/CVE-2026-52747  
                  modsecurity2 | CVE-2026-30923   | https://security-tracker.debian.org/tracker/CVE-2026-30923  
                         mp4v2 | CVE-2023-33719   | https://security-tracker.debian.org/tracker/CVE-2023-33719  
                         mp4v2 | CVE-2023-33716   | https://security-tracker.debian.org/tracker/CVE-2023-33716  
                         mupdf | CVE-2025-71382   | https://security-tracker.debian.org/tracker/CVE-2025-71382  
                         mupdf | CVE-2025-46206   | https://security-tracker.debian.org/tracker/CVE-2025-46206  
                         mupdf | CVE-2026-7233    | https://security-tracker.debian.org/tracker/CVE-2026-7233   
                         mupdf | CVE-2026-40505   | https://security-tracker.debian.org/tracker/CVE-2026-40505  
                          mutt | CVE-2011-1429    | https://security-tracker.debian.org/tracker/CVE-2011-1429   
                       netdata | CVE-2025-71385   | https://security-tracker.debian.org/tracker/CVE-2025-71385  
                          ogre | CVE-2025-11017   | https://security-tracker.debian.org/tracker/CVE-2025-11017  
                          ogre | CVE-2025-11014   | https://security-tracker.debian.org/tracker/CVE-2025-11014  
                    open-iscsi | CVE-2020-13987   | https://security-tracker.debian.org/tracker/CVE-2020-13987  
                      opendoas | CVE-2023-28339   | https://security-tracker.debian.org/tracker/CVE-2023-28339  
                openfpgaloader | CVE-2026-35170   | https://security-tracker.debian.org/tracker/CVE-2026-35170  
                openfpgaloader | CVE-2026-35176   | https://security-tracker.debian.org/tracker/CVE-2026-35176  
                       openssh | CVE-2007-2768    | https://security-tracker.debian.org/tracker/CVE-2007-2768   
                       openssh | CVE-2008-3844    | https://security-tracker.debian.org/tracker/CVE-2008-3844   
                       openssh | CVE-2023-51767   | https://security-tracker.debian.org/tracker/CVE-2023-51767  
                   openvmtools | CVE-2014-4199    | https://security-tracker.debian.org/tracker/CVE-2014-4199   
                   openvmtools | CVE-2014-4200    | https://security-tracker.debian.org/tracker/CVE-2014-4200   
                         p7zip | CVE-2017-17969   | https://security-tracker.debian.org/tracker/CVE-2017-17969  
                         p7zip | CVE-2018-5996    | https://security-tracker.debian.org/tracker/CVE-2018-5996   
                        parsec | CVE-2018-6651    | https://security-tracker.debian.org/tracker/CVE-2018-6651   
                        parsec | CVE-2023-37250   | https://security-tracker.debian.org/tracker/CVE-2023-37250  
       perl-lwp-protocol-https | CVE-2014-3230    | https://security-tracker.debian.org/tracker/CVE-2014-3230   
                           php | CVE-2007-3205    | https://security-tracker.debian.org/tracker/CVE-2007-3205   
                        podman | CVE-2022-2989    | https://security-tracker.debian.org/tracker/CVE-2022-2989   
                        podman | CVE-2026-57231   | https://security-tracker.debian.org/tracker/CVE-2026-57231  
                        podman | CVE-2026-55686   | https://security-tracker.debian.org/tracker/CVE-2026-55686  
                proxychains-ng | CVE-2025-34451   | https://security-tracker.debian.org/tracker/CVE-2025-34451  
                     python-py | CVE-2022-42969   | https://security-tracker.debian.org/tracker/CVE-2022-42969  
                          qemu | CVE-2021-20255   | https://security-tracker.debian.org/tracker/CVE-2021-20255  
                          qemu | CVE-2023-1386    | https://security-tracker.debian.org/tracker/CVE-2023-1386   
                        ranger | CVE-2024-55532   | https://security-tracker.debian.org/tracker/CVE-2024-55532  
                        ranger | CVE-2025-59059   | https://security-tracker.debian.org/tracker/CVE-2025-59059  
                        ranger | CVE-2025-59060   | https://security-tracker.debian.org/tracker/CVE-2025-59060  
                        ranger | CVE-2026-65948   | https://security-tracker.debian.org/tracker/CVE-2026-65948  
                        ranger | CVE-2026-65945   | https://security-tracker.debian.org/tracker/CVE-2026-65945  
                        ranger | CVE-2026-65942   | https://security-tracker.debian.org/tracker/CVE-2026-65942  
                        ranger | CVE-2026-28672   | https://security-tracker.debian.org/tracker/CVE-2026-28672  
                        ranger | CVE-2026-42537   | https://security-tracker.debian.org/tracker/CVE-2026-42537  
                        ranger | CVE-2026-40920   | https://security-tracker.debian.org/tracker/CVE-2026-40920  
                        ranger | CVE-2026-55799   | https://security-tracker.debian.org/tracker/CVE-2026-55799  
                        ranger | CVE-2026-55814   | https://security-tracker.debian.org/tracker/CVE-2026-55814  
                        ranger | CVE-2026-44416   | https://security-tracker.debian.org/tracker/CVE-2026-44416  
                        ranger | CVE-2026-32227   | https://security-tracker.debian.org/tracker/CVE-2026-32227  
                       rsyslog | CVE-2026-129837  | https://security-tracker.debian.org/tracker/CVE-2026-129837 
                        samba4 | CVE-2011-2411    | https://security-tracker.debian.org/tracker/CVE-2011-2411   
                           sdl | CVE-2019-7575    | https://security-tracker.debian.org/tracker/CVE-2019-7575   
                           sdl | CVE-2019-7573    | https://security-tracker.debian.org/tracker/CVE-2019-7573   
                           sdl | CVE-2019-7574    | https://security-tracker.debian.org/tracker/CVE-2019-7574   
                           sdl | CVE-2019-7576    | https://security-tracker.debian.org/tracker/CVE-2019-7576   
                           sdl | CVE-2019-7578    | https://security-tracker.debian.org/tracker/CVE-2019-7578   
                           sdl | CVE-2019-7572    | https://security-tracker.debian.org/tracker/CVE-2019-7572   
                           sdl | CVE-2019-7577    | https://security-tracker.debian.org/tracker/CVE-2019-7577   
                           sdl | CVE-2019-7637    | https://security-tracker.debian.org/tracker/CVE-2019-7637   
                           sdl | CVE-2019-7636    | https://security-tracker.debian.org/tracker/CVE-2019-7636   
                           sdl | CVE-2019-7635    | https://security-tracker.debian.org/tracker/CVE-2019-7635   
                           sdl | CVE-2019-7638    | https://security-tracker.debian.org/tracker/CVE-2019-7638   
                           sdl | CVE-2019-14906   | https://security-tracker.debian.org/tracker/CVE-2019-14906  
                           sdl | CVE-2019-13616   | https://security-tracker.debian.org/tracker/CVE-2019-13616  
                    sdl2_image | CVE-2026-35444   | https://security-tracker.debian.org/tracker/CVE-2026-35444  
                     sdl_image | CVE-2026-35444   | https://security-tracker.debian.org/tracker/CVE-2026-35444  
                         smack | CVE-2014-0364    | https://security-tracker.debian.org/tracker/CVE-2014-0364   
                         smack | CVE-2014-0363    | https://security-tracker.debian.org/tracker/CVE-2014-0363   
                         smack | CVE-2016-10027   | https://security-tracker.debian.org/tracker/CVE-2016-10027  
                    strongswan | CVE-2026-78132   | https://security-tracker.debian.org/tracker/CVE-2026-78132  
                    strongswan | CVE-2026-78126   | https://security-tracker.debian.org/tracker/CVE-2026-78126  
                    strongswan | CVE-2026-78131   | https://security-tracker.debian.org/tracker/CVE-2026-78131  
                    strongswan | CVE-2026-78133   | https://security-tracker.debian.org/tracker/CVE-2026-78133  
                    strongswan | CVE-2026-78123   | https://security-tracker.debian.org/tracker/CVE-2026-78123  
                    strongswan | CVE-2026-78135   | https://security-tracker.debian.org/tracker/CVE-2026-78135  
                    strongswan | CVE-2026-78134   | https://security-tracker.debian.org/tracker/CVE-2026-78134  
                    strongswan | CVE-2026-78124   | https://security-tracker.debian.org/tracker/CVE-2026-78124  
                    strongswan | CVE-2026-78127   | https://security-tracker.debian.org/tracker/CVE-2026-78127  
                    strongswan | CVE-2026-78130   | https://security-tracker.debian.org/tracker/CVE-2026-78130  
                    strongswan | CVE-2026-78129   | https://security-tracker.debian.org/tracker/CVE-2026-78129  
                     syslog-ng | CVE-2022-38725   | https://security-tracker.debian.org/tracker/CVE-2022-38725  
                           tar | CVE-2026-18508   | https://security-tracker.debian.org/tracker/CVE-2026-18508  
                           tar | CVE-2026-18477   | https://security-tracker.debian.org/tracker/CVE-2026-18477  
                     tinyproxy | CVE-2026-31842   | https://security-tracker.debian.org/tracker/CVE-2026-31842  
                           tor | CVE-2017-16541   | https://security-tracker.debian.org/tracker/CVE-2017-16541  
                           upx | CVE-2023-23456   | https://security-tracker.debian.org/tracker/CVE-2023-23456  
                           upx | CVE-2023-23457   | https://security-tracker.debian.org/tracker/CVE-2023-23457  
                           upx | CVE-2024-3209    | https://security-tracker.debian.org/tracker/CVE-2024-3209   
                           upx | CVE-2025-2849    | https://security-tracker.debian.org/tracker/CVE-2025-2849   
                    util-linux | CVE-2026-13595   | https://security-tracker.debian.org/tracker/CVE-2026-13595  
               util-linux-libs | CVE-2026-13595   | https://security-tracker.debian.org/tracker/CVE-2026-13595  
                          wget | CVE-2026-58472   | https://security-tracker.debian.org/tracker/CVE-2026-58472  
                           xen | CVE-2014-3672    | https://security-tracker.debian.org/tracker/CVE-2014-3672   
                           xen | CVE-2015-7504    | https://security-tracker.debian.org/tracker/CVE-2015-7504   
                           xen | CVE-2016-9383    | https://security-tracker.debian.org/tracker/CVE-2016-9383   
                           xen | CVE-2016-9380    | https://security-tracker.debian.org/tracker/CVE-2016-9380   
                           xen | CVE-2016-9386    | https://security-tracker.debian.org/tracker/CVE-2016-9386   
                           xen | CVE-2016-9379    | https://security-tracker.debian.org/tracker/CVE-2016-9379   
                           xen | CVE-2017-12134   | https://security-tracker.debian.org/tracker/CVE-2017-12134  
                           xen | CVE-2017-12137   | https://security-tracker.debian.org/tracker/CVE-2017-12137  
                           xen | CVE-2017-12135   | https://security-tracker.debian.org/tracker/CVE-2017-12135  
                           xen | CVE-2018-5244    | https://security-tracker.debian.org/tracker/CVE-2018-5244   
                           xen | CVE-2021-28696   | https://security-tracker.debian.org/tracker/CVE-2021-28696  
                           xen | CVE-2021-28695   | https://security-tracker.debian.org/tracker/CVE-2021-28695  
                           xen | CVE-2021-28698   | https://security-tracker.debian.org/tracker/CVE-2021-28698  
                           xen | CVE-2021-28699   | https://security-tracker.debian.org/tracker/CVE-2021-28699  
                           xen | CVE-2021-28694   | https://security-tracker.debian.org/tracker/CVE-2021-28694  
                           xen | CVE-2021-28692   | https://security-tracker.debian.org/tracker/CVE-2021-28692  
                           xen | CVE-2021-28700   | https://security-tracker.debian.org/tracker/CVE-2021-28700  
                           xen | CVE-2021-28701   | https://security-tracker.debian.org/tracker/CVE-2021-28701  
                           xen | CVE-2021-28703   | https://security-tracker.debian.org/tracker/CVE-2021-28703  
                           xen | CVE-2021-26313   | https://security-tracker.debian.org/tracker/CVE-2021-26313  
                           xen | CVE-2021-26314   | https://security-tracker.debian.org/tracker/CVE-2021-26314  
                           xen | CVE-2022-26363   | https://security-tracker.debian.org/tracker/CVE-2022-26363  
                           xen | CVE-2022-26364   | https://security-tracker.debian.org/tracker/CVE-2022-26364  
                           xen | CVE-2022-26362   | https://security-tracker.debian.org/tracker/CVE-2022-26362  
                           xen | CVE-2022-23033   | https://security-tracker.debian.org/tracker/CVE-2022-23033  
                           xen | CVE-2022-23035   | https://security-tracker.debian.org/tracker/CVE-2022-23035  
                           xen | CVE-2022-21125   | https://security-tracker.debian.org/tracker/CVE-2022-21125  
                           xen | CVE-2022-21166   | https://security-tracker.debian.org/tracker/CVE-2022-21166  
                           xen | CVE-2022-21123   | https://security-tracker.debian.org/tracker/CVE-2022-21123  
                           xen | CVE-2022-21127   | https://security-tracker.debian.org/tracker/CVE-2022-21127  
                           xen | CVE-2022-42332   | https://security-tracker.debian.org/tracker/CVE-2022-42332  
                           xen | CVE-2022-42324   | https://security-tracker.debian.org/tracker/CVE-2022-42324  
                           xen | CVE-2022-42319   | https://security-tracker.debian.org/tracker/CVE-2022-42319  
                           xen | CVE-2022-42325   | https://security-tracker.debian.org/tracker/CVE-2022-42325  
                           xen | CVE-2022-42326   | https://security-tracker.debian.org/tracker/CVE-2022-42326  
                           xen | CVE-2022-33747   | https://security-tracker.debian.org/tracker/CVE-2022-33747  
                           xen | CVE-2022-33745   | https://security-tracker.debian.org/tracker/CVE-2022-33745  
                           xen | CVE-2022-33748   | https://security-tracker.debian.org/tracker/CVE-2022-33748  
                           xen | CVE-2023-46839   | https://security-tracker.debian.org/tracker/CVE-2023-46839  
                           xen | CVE-2023-46842   | https://security-tracker.debian.org/tracker/CVE-2023-46842  
                           xen | CVE-2023-46836   | https://security-tracker.debian.org/tracker/CVE-2023-46836  
                           xen | CVE-2023-46840   | https://security-tracker.debian.org/tracker/CVE-2023-46840  
                           xen | CVE-2023-46841   | https://security-tracker.debian.org/tracker/CVE-2023-46841  
                           xen | CVE-2023-46835   | https://security-tracker.debian.org/tracker/CVE-2023-46835  
                           xen | CVE-2023-34325   | https://security-tracker.debian.org/tracker/CVE-2023-34325  
                           xen | CVE-2023-34320   | https://security-tracker.debian.org/tracker/CVE-2023-34320  
                           xen | CVE-2023-34319   | https://security-tracker.debian.org/tracker/CVE-2023-34319  
                           xen | CVE-2023-34326   | https://security-tracker.debian.org/tracker/CVE-2023-34326  
                           xen | CVE-2023-34327   | https://security-tracker.debian.org/tracker/CVE-2023-34327  
                           xen | CVE-2024-31143   | https://security-tracker.debian.org/tracker/CVE-2024-31143  
                           xen | CVE-2024-31145   | https://security-tracker.debian.org/tracker/CVE-2024-31145  
                           xen | CVE-2024-45817   | https://security-tracker.debian.org/tracker/CVE-2024-45817  
                           xen | CVE-2024-45819   | https://security-tracker.debian.org/tracker/CVE-2024-45819  
                           xen | CVE-2025-27465   | https://security-tracker.debian.org/tracker/CVE-2025-27465  
                           xen | CVE-2025-58147   | https://security-tracker.debian.org/tracker/CVE-2025-58147  
                           xen | CVE-2025-58148   | https://security-tracker.debian.org/tracker/CVE-2025-58148  
                           xen | CVE-2025-58149   | https://security-tracker.debian.org/tracker/CVE-2025-58149  
                           xen | CVE-2025-1713    | https://security-tracker.debian.org/tracker/CVE-2025-1713   
                           xen | CVE-2026-23555   | https://security-tracker.debian.org/tracker/CVE-2026-23555  
                           xen | CVE-2026-23554   | https://security-tracker.debian.org/tracker/CVE-2026-23554  
                           xen | CVE-2026-23558   | https://security-tracker.debian.org/tracker/CVE-2026-23558  
                           xen | CVE-2026-23553   | https://security-tracker.debian.org/tracker/CVE-2026-23553  
                           xen | CVE-2026-23557   | https://security-tracker.debian.org/tracker/CVE-2026-23557  
           xserver_xorg-server | CVE-2023-5574    | https://security-tracker.debian.org/tracker/CVE-2023-5574   
           xserver_xorg-server | CVE-2026-56000   | https://security-tracker.debian.org/tracker/CVE-2026-56000  
           xserver_xorg-server | CVE-2026-55999   | https://security-tracker.debian.org/tracker/CVE-2026-55999  
                          yajl | CVE-2023-33460   | https://security-tracker.debian.org/tracker/CVE-2023-33460  
                          yasm | CVE-2021-33464   | https://security-tracker.debian.org/tracker/CVE-2021-33464  
                          yasm | CVE-2021-33467   | https://security-tracker.debian.org/tracker/CVE-2021-33467  
                          yasm | CVE-2021-33455   | https://security-tracker.debian.org/tracker/CVE-2021-33455  
                          yasm | CVE-2021-33458   | https://security-tracker.debian.org/tracker/CVE-2021-33458  
                          yasm | CVE-2021-33461   | https://security-tracker.debian.org/tracker/CVE-2021-33461  
                          yasm | CVE-2021-33457   | https://security-tracker.debian.org/tracker/CVE-2021-33457  
                          yasm | CVE-2021-33465   | https://security-tracker.debian.org/tracker/CVE-2021-33465  
                          yasm | CVE-2021-33460   | https://security-tracker.debian.org/tracker/CVE-2021-33460  
                          yasm | CVE-2021-33462   | https://security-tracker.debian.org/tracker/CVE-2021-33462  
                          yasm | CVE-2021-33463   | https://security-tracker.debian.org/tracker/CVE-2021-33463  
                          yasm | CVE-2021-33466   | https://security-tracker.debian.org/tracker/CVE-2021-33466  
                          yasm | CVE-2021-33468   | https://security-tracker.debian.org/tracker/CVE-2021-33468  
                          yasm | CVE-2021-33456   | https://security-tracker.debian.org/tracker/CVE-2021-33456  
                          yasm | CVE-2021-33459   | https://security-tracker.debian.org/tracker/CVE-2021-33459  
                          yasm | CVE-2023-51258   | https://security-tracker.debian.org/tracker/CVE-2023-51258  
                          yasm | CVE-2023-31973   | https://security-tracker.debian.org/tracker/CVE-2023-31973  
                          yasm | CVE-2023-31974   | https://security-tracker.debian.org/tracker/CVE-2023-31974  
                          yasm | CVE-2023-31972   | https://security-tracker.debian.org/tracker/CVE-2023-31972  

CVEs for the '2026.11.x' branch
-------------------------------

             name              |       CVE        |                             link                            
-------------------------------+------------------+--------------------------------------------------------------
                         argus | CVE-2011-3332    | https://security-tracker.debian.org/tracker/CVE-2011-3332   
                         asn1c | CVE-2017-12966   | https://security-tracker.debian.org/tracker/CVE-2017-12966  
                         asn1c | CVE-2020-23911   | https://security-tracker.debian.org/tracker/CVE-2020-23911  
                         asn1c | CVE-2020-23910   | https://security-tracker.debian.org/tracker/CVE-2020-23910  
                         avahi | CVE-2025-59529   | https://security-tracker.debian.org/tracker/CVE-2025-59529  
                    berkeleydb | CVE-2017-3610    | https://security-tracker.debian.org/tracker/CVE-2017-3610   
                    berkeleydb | CVE-2017-3616    | https://security-tracker.debian.org/tracker/CVE-2017-3616   
                    berkeleydb | CVE-2017-3608    | https://security-tracker.debian.org/tracker/CVE-2017-3608   
                    berkeleydb | CVE-2017-3604    | https://security-tracker.debian.org/tracker/CVE-2017-3604   
                    berkeleydb | CVE-2017-3614    | https://security-tracker.debian.org/tracker/CVE-2017-3614   
                    berkeleydb | CVE-2017-3617    | https://security-tracker.debian.org/tracker/CVE-2017-3617   
                    berkeleydb | CVE-2017-3606    | https://security-tracker.debian.org/tracker/CVE-2017-3606   
                    berkeleydb | CVE-2017-3607    | https://security-tracker.debian.org/tracker/CVE-2017-3607   
                    berkeleydb | CVE-2017-3609    | https://security-tracker.debian.org/tracker/CVE-2017-3609   
                    berkeleydb | CVE-2017-3611    | https://security-tracker.debian.org/tracker/CVE-2017-3611   
                    berkeleydb | CVE-2017-3613    | https://security-tracker.debian.org/tracker/CVE-2017-3613   
                    berkeleydb | CVE-2017-3605    | https://security-tracker.debian.org/tracker/CVE-2017-3605   
                    berkeleydb | CVE-2017-3612    | https://security-tracker.debian.org/tracker/CVE-2017-3612   
                    berkeleydb | CVE-2017-3615    | https://security-tracker.debian.org/tracker/CVE-2017-3615   
                    berkeleydb | CVE-2019-2708    | https://security-tracker.debian.org/tracker/CVE-2019-2708   
                    berkeleydb | CVE-2020-2981    | https://security-tracker.debian.org/tracker/CVE-2020-2981   
           binutils-bare-metal | CVE-2026-90828   | https://security-tracker.debian.org/tracker/CVE-2026-90828  
           binutils-bare-metal | CVE-2026-90803   | https://security-tracker.debian.org/tracker/CVE-2026-90803  
           binutils-bare-metal | CVE-2026-90804   | https://security-tracker.debian.org/tracker/CVE-2026-90804  
           binutils-bare-metal | CVE-2026-90829   | https://security-tracker.debian.org/tracker/CVE-2026-90829  
           binutils-bare-metal | CVE-2026-90801   | https://security-tracker.debian.org/tracker/CVE-2026-90801  
           binutils-bare-metal | CVE-2026-90802   | https://security-tracker.debian.org/tracker/CVE-2026-90802  
           binutils-bare-metal | CVE-2026-90830   | https://security-tracker.debian.org/tracker/CVE-2026-90830  
           binutils-bare-metal | CVE-2026-90831   | https://security-tracker.debian.org/tracker/CVE-2026-90831  
           binutils-bare-metal | CVE-2026-91782   | https://security-tracker.debian.org/tracker/CVE-2026-91782  
           binutils-bare-metal | CVE-2026-91781   | https://security-tracker.debian.org/tracker/CVE-2026-91781  
           binutils-bare-metal | CVE-2026-91779   | https://security-tracker.debian.org/tracker/CVE-2026-91779  
           binutils-bare-metal | CVE-2026-91780   | https://security-tracker.debian.org/tracker/CVE-2026-91780  
                         bison | CVE-2026-56390   | https://security-tracker.debian.org/tracker/CVE-2026-56390  
                         bison | CVE-2026-56389   | https://security-tracker.debian.org/tracker/CVE-2026-56389  
                       bitcoin | CVE-2012-4682    | https://security-tracker.debian.org/tracker/CVE-2012-4682   
                       bitcoin | CVE-2012-4683    | https://security-tracker.debian.org/tracker/CVE-2012-4683   
                       bitcoin | CVE-2012-1909    | https://security-tracker.debian.org/tracker/CVE-2012-1909   
                       bitcoin | CVE-2013-2293    | https://security-tracker.debian.org/tracker/CVE-2013-2293   
                       bitcoin | CVE-2013-2272    | https://security-tracker.debian.org/tracker/CVE-2013-2272   
                       bitcoin | CVE-2013-2273    | https://security-tracker.debian.org/tracker/CVE-2013-2273   
                       bitcoin | CVE-2013-2292    | https://security-tracker.debian.org/tracker/CVE-2013-2292   
                       bitcoin | CVE-2013-3220    | https://security-tracker.debian.org/tracker/CVE-2013-3220   
                         botan | CVE-2026-44378   | https://security-tracker.debian.org/tracker/CVE-2026-44378  
                       busybox | CVE-2026-38755   | https://security-tracker.debian.org/tracker/CVE-2026-38755  
                       busybox | CVE-2026-38754   | https://security-tracker.debian.org/tracker/CVE-2026-38754  
                       busybox | CVE-2026-38753   | https://security-tracker.debian.org/tracker/CVE-2026-38753  
                        bwm-ng | CVE-2023-26129   | https://security-tracker.debian.org/tracker/CVE-2023-26129  
                      civetweb | CVE-2026-5789    | https://security-tracker.debian.org/tracker/CVE-2026-5789   
                         cjson | CVE-2026-67216   | https://security-tracker.debian.org/tracker/CVE-2026-67216  
                         cjson | CVE-2026-67217   | https://security-tracker.debian.org/tracker/CVE-2026-67217  
                         cjson | CVE-2026-67215   | https://security-tracker.debian.org/tracker/CVE-2026-67215  
                         cjson | CVE-2026-16554   | https://security-tracker.debian.org/tracker/CVE-2026-16554  
                     coreutils | CVE-2016-2781    | https://security-tracker.debian.org/tracker/CVE-2016-2781   
                          cpio | CVE-2010-4226    | https://security-tracker.debian.org/tracker/CVE-2010-4226   
                          crun | CVE-2026-30892   | https://security-tracker.debian.org/tracker/CVE-2026-30892  
               cryptodev-linux | CVE-2026-28529   | https://security-tracker.debian.org/tracker/CVE-2026-28529  
                      cryptopp | CVE-2023-50981   | https://security-tracker.debian.org/tracker/CVE-2023-50981  
                      cryptopp | CVE-2023-50979   | https://security-tracker.debian.org/tracker/CVE-2023-50979  
                      cryptopp | CVE-2023-50980   | https://security-tracker.debian.org/tracker/CVE-2023-50980  
                          cups | CVE-2026-107885  | https://security-tracker.debian.org/tracker/CVE-2026-107885 
                        docker | CVE-2014-0048    | https://security-tracker.debian.org/tracker/CVE-2014-0048   
                        docker | CVE-2014-8179    | https://security-tracker.debian.org/tracker/CVE-2014-8179   
                        docker | CVE-2014-8178    | https://security-tracker.debian.org/tracker/CVE-2014-8178   
                        docker | CVE-2015-3627    | https://security-tracker.debian.org/tracker/CVE-2015-3627   
                        docker | CVE-2015-3630    | https://security-tracker.debian.org/tracker/CVE-2015-3630   
                        docker | CVE-2015-3631    | https://security-tracker.debian.org/tracker/CVE-2015-3631   
                        docker | CVE-2015-1843    | https://security-tracker.debian.org/tracker/CVE-2015-1843   
                        docker | CVE-2016-3697    | https://security-tracker.debian.org/tracker/CVE-2016-3697   
                        docker | CVE-2017-14992   | https://security-tracker.debian.org/tracker/CVE-2017-14992  
                        docker | CVE-2019-13509   | https://security-tracker.debian.org/tracker/CVE-2019-13509  
                        docker | CVE-2019-15752   | https://security-tracker.debian.org/tracker/CVE-2019-15752  
                        docker | CVE-2019-5736    | https://security-tracker.debian.org/tracker/CVE-2019-5736   
                        docker | CVE-2019-16884   | https://security-tracker.debian.org/tracker/CVE-2019-16884  
                        docker | CVE-2019-13139   | https://security-tracker.debian.org/tracker/CVE-2019-13139  
                        docker | CVE-2020-27534   | https://security-tracker.debian.org/tracker/CVE-2020-27534  
                        docker | CVE-2021-33183   | https://security-tracker.debian.org/tracker/CVE-2021-33183  
                        docker | CVE-2021-21284   | https://security-tracker.debian.org/tracker/CVE-2021-21284  
                        docker | CVE-2021-21285   | https://security-tracker.debian.org/tracker/CVE-2021-21285  
                        docker | CVE-2021-3162    | https://security-tracker.debian.org/tracker/CVE-2021-3162   
                        docker | CVE-2022-25365   | https://security-tracker.debian.org/tracker/CVE-2022-25365  
                      easy-rsa | CVE-2024-13454   | https://security-tracker.debian.org/tracker/CVE-2024-13454  
                          edk2 | CVE-2014-8271    | https://security-tracker.debian.org/tracker/CVE-2014-8271   
                         emlog | CVE-2021-44584   | https://security-tracker.debian.org/tracker/CVE-2021-44584  
                         emlog | CVE-2022-1526    | https://security-tracker.debian.org/tracker/CVE-2022-1526   
                         emlog | CVE-2022-3968    | https://security-tracker.debian.org/tracker/CVE-2022-3968   
                         emlog | CVE-2023-43291   | https://security-tracker.debian.org/tracker/CVE-2023-43291  
                         emlog | CVE-2024-12842   | https://security-tracker.debian.org/tracker/CVE-2024-12842  
                         emlog | CVE-2024-12846   | https://security-tracker.debian.org/tracker/CVE-2024-12846  
                         emlog | CVE-2024-12843   | https://security-tracker.debian.org/tracker/CVE-2024-12843  
                         emlog | CVE-2024-12841   | https://security-tracker.debian.org/tracker/CVE-2024-12841  
                         emlog | CVE-2024-12845   | https://security-tracker.debian.org/tracker/CVE-2024-12845  
                         emlog | CVE-2024-12844   | https://security-tracker.debian.org/tracker/CVE-2024-12844  
                         emlog | CVE-2024-46540   | https://security-tracker.debian.org/tracker/CVE-2024-46540  
                         emlog | CVE-2024-50655   | https://security-tracker.debian.org/tracker/CVE-2024-50655  
                         emlog | CVE-2025-53926   | https://security-tracker.debian.org/tracker/CVE-2025-53926  
                         emlog | CVE-2025-53923   | https://security-tracker.debian.org/tracker/CVE-2025-53923  
                         emlog | CVE-2025-53924   | https://security-tracker.debian.org/tracker/CVE-2025-53924  
                         emlog | CVE-2025-53925   | https://security-tracker.debian.org/tracker/CVE-2025-53925  
                         emlog | CVE-2025-61930   | https://security-tracker.debian.org/tracker/CVE-2025-61930  
                         emlog | CVE-2025-61769   | https://security-tracker.debian.org/tracker/CVE-2025-61769  
                         emlog | CVE-2025-47787   | https://security-tracker.debian.org/tracker/CVE-2025-47787  
                         emlog | CVE-2025-47785   | https://security-tracker.debian.org/tracker/CVE-2025-47785  
                         emlog | CVE-2025-47784   | https://security-tracker.debian.org/tracker/CVE-2025-47784  
                         emlog | CVE-2025-61597   | https://security-tracker.debian.org/tracker/CVE-2025-61597  
                         emlog | CVE-2025-61599   | https://security-tracker.debian.org/tracker/CVE-2025-61599  
                         emlog | CVE-2025-30372   | https://security-tracker.debian.org/tracker/CVE-2025-30372  
                         emlog | CVE-2025-9296    | https://security-tracker.debian.org/tracker/CVE-2025-9296   
                         emlog | CVE-2025-5886    | https://security-tracker.debian.org/tracker/CVE-2025-5886   
                         emlog | CVE-2026-22799   | https://security-tracker.debian.org/tracker/CVE-2026-22799  
                         emlog | CVE-2026-34229   | https://security-tracker.debian.org/tracker/CVE-2026-34229  
                         emlog | CVE-2026-34228   | https://security-tracker.debian.org/tracker/CVE-2026-34228  
                         emlog | CVE-2026-34607   | https://security-tracker.debian.org/tracker/CVE-2026-34607  
                         emlog | CVE-2026-21433   | https://security-tracker.debian.org/tracker/CVE-2026-21433  
                         emlog | CVE-2026-31954   | https://security-tracker.debian.org/tracker/CVE-2026-31954  
                         emlog | CVE-2026-34788   | https://security-tracker.debian.org/tracker/CVE-2026-34788  
                         emlog | CVE-2026-34787   | https://security-tracker.debian.org/tracker/CVE-2026-34787  
                        erlang | CVE-2026-48860   | https://security-tracker.debian.org/tracker/CVE-2026-48860  
                        erlang | CVE-2026-48856   | https://security-tracker.debian.org/tracker/CVE-2026-48856  
                        erlang | CVE-2026-48858   | https://security-tracker.debian.org/tracker/CVE-2026-48858  
                        erlang | CVE-2026-48855   | https://security-tracker.debian.org/tracker/CVE-2026-48855  
                        erlang | CVE-2026-42792   | https://security-tracker.debian.org/tracker/CVE-2026-42792  
                        erlang | CVE-2026-53422   | https://security-tracker.debian.org/tracker/CVE-2026-53422  
                        erlang | CVE-2026-55952   | https://security-tracker.debian.org/tracker/CVE-2026-55952  
                        erlang | CVE-2026-55950   | https://security-tracker.debian.org/tracker/CVE-2026-55950  
                        erlang | CVE-2026-55953   | https://security-tracker.debian.org/tracker/CVE-2026-55953  
                        erlang | CVE-2026-49760   | https://security-tracker.debian.org/tracker/CVE-2026-49760  
                        erlang | CVE-2026-49759   | https://security-tracker.debian.org/tracker/CVE-2026-49759  
                        erlang | CVE-2026-58227   | https://security-tracker.debian.org/tracker/CVE-2026-58227  
                        erlang | CVE-2026-55737   | https://security-tracker.debian.org/tracker/CVE-2026-55737  
                        erlang | CVE-2026-54887   | https://security-tracker.debian.org/tracker/CVE-2026-54887  
                        erlang | CVE-2026-54886   | https://security-tracker.debian.org/tracker/CVE-2026-54886  
                        erlang | CVE-2026-54891   | https://security-tracker.debian.org/tracker/CVE-2026-54891  
                        erlang | CVE-2026-59251   | https://security-tracker.debian.org/tracker/CVE-2026-59251  
                        ffmpeg | CVE-2025-25469   | https://security-tracker.debian.org/tracker/CVE-2025-25469  
                        ffmpeg | CVE-2025-25468   | https://security-tracker.debian.org/tracker/CVE-2025-25468  
                        ffmpeg | CVE-2026-137908  | https://security-tracker.debian.org/tracker/CVE-2026-137908 
                        ffmpeg | CVE-2026-137911  | https://security-tracker.debian.org/tracker/CVE-2026-137911 
                        ffmpeg | CVE-2026-137910  | https://security-tracker.debian.org/tracker/CVE-2026-137910 
                        ffmpeg | CVE-2026-137909  | https://security-tracker.debian.org/tracker/CVE-2026-137909 
                        ffmpeg | CVE-2026-135729  | https://security-tracker.debian.org/tracker/CVE-2026-135729 
                        ffmpeg | CVE-2026-135710  | https://security-tracker.debian.org/tracker/CVE-2026-135710 
                        ffmpeg | CVE-2026-135743  | https://security-tracker.debian.org/tracker/CVE-2026-135743 
                        ffmpeg | CVE-2026-135733  | https://security-tracker.debian.org/tracker/CVE-2026-135733 
                        ffmpeg | CVE-2026-135727  | https://security-tracker.debian.org/tracker/CVE-2026-135727 
                        ffmpeg | CVE-2026-135709  | https://security-tracker.debian.org/tracker/CVE-2026-135709 
                        ffmpeg | CVE-2026-135714  | https://security-tracker.debian.org/tracker/CVE-2026-135714 
                        ffmpeg | CVE-2026-135708  | https://security-tracker.debian.org/tracker/CVE-2026-135708 
                        ffmpeg | CVE-2026-135704  | https://security-tracker.debian.org/tracker/CVE-2026-135704 
                        ffmpeg | CVE-2026-135707  | https://security-tracker.debian.org/tracker/CVE-2026-135707 
                        ffmpeg | CVE-2026-135711  | https://security-tracker.debian.org/tracker/CVE-2026-135711 
                        ffmpeg | CVE-2026-135737  | https://security-tracker.debian.org/tracker/CVE-2026-135737 
                        ffmpeg | CVE-2026-135723  | https://security-tracker.debian.org/tracker/CVE-2026-135723 
                        ffmpeg | CVE-2026-135739  | https://security-tracker.debian.org/tracker/CVE-2026-135739 
                        ffmpeg | CVE-2026-135717  | https://security-tracker.debian.org/tracker/CVE-2026-135717 
                        ffmpeg | CVE-2026-135740  | https://security-tracker.debian.org/tracker/CVE-2026-135740 
                        ffmpeg | CVE-2026-135718  | https://security-tracker.debian.org/tracker/CVE-2026-135718 
                        ffmpeg | CVE-2026-135731  | https://security-tracker.debian.org/tracker/CVE-2026-135731 
                        ffmpeg | CVE-2026-135724  | https://security-tracker.debian.org/tracker/CVE-2026-135724 
                        ffmpeg | CVE-2026-135726  | https://security-tracker.debian.org/tracker/CVE-2026-135726 
                        ffmpeg | CVE-2026-135730  | https://security-tracker.debian.org/tracker/CVE-2026-135730 
                        ffmpeg | CVE-2026-135735  | https://security-tracker.debian.org/tracker/CVE-2026-135735 
                        ffmpeg | CVE-2026-135738  | https://security-tracker.debian.org/tracker/CVE-2026-135738 
                        ffmpeg | CVE-2026-135742  | https://security-tracker.debian.org/tracker/CVE-2026-135742 
                        ffmpeg | CVE-2026-135734  | https://security-tracker.debian.org/tracker/CVE-2026-135734 
                        ffmpeg | CVE-2026-135713  | https://security-tracker.debian.org/tracker/CVE-2026-135713 
                        ffmpeg | CVE-2026-135745  | https://security-tracker.debian.org/tracker/CVE-2026-135745 
                        ffmpeg | CVE-2026-135715  | https://security-tracker.debian.org/tracker/CVE-2026-135715 
                        ffmpeg | CVE-2026-135705  | https://security-tracker.debian.org/tracker/CVE-2026-135705 
                        ffmpeg | CVE-2026-135741  | https://security-tracker.debian.org/tracker/CVE-2026-135741 
                        ffmpeg | CVE-2026-135725  | https://security-tracker.debian.org/tracker/CVE-2026-135725 
                        ffmpeg | CVE-2026-135728  | https://security-tracker.debian.org/tracker/CVE-2026-135728 
                        ffmpeg | CVE-2026-135719  | https://security-tracker.debian.org/tracker/CVE-2026-135719 
                        ffmpeg | CVE-2026-135722  | https://security-tracker.debian.org/tracker/CVE-2026-135722 
                        ffmpeg | CVE-2026-135706  | https://security-tracker.debian.org/tracker/CVE-2026-135706 
                        ffmpeg | CVE-2026-135732  | https://security-tracker.debian.org/tracker/CVE-2026-135732 
                        ffmpeg | CVE-2026-135721  | https://security-tracker.debian.org/tracker/CVE-2026-135721 
                        ffmpeg | CVE-2026-135744  | https://security-tracker.debian.org/tracker/CVE-2026-135744 
                        ffmpeg | CVE-2026-135703  | https://security-tracker.debian.org/tracker/CVE-2026-135703 
                        ffmpeg | CVE-2026-135712  | https://security-tracker.debian.org/tracker/CVE-2026-135712 
                        ffmpeg | CVE-2026-135736  | https://security-tracker.debian.org/tracker/CVE-2026-135736 
                        ffmpeg | CVE-2026-135716  | https://security-tracker.debian.org/tracker/CVE-2026-135716 
                       flannel | CVE-2026-32241   | https://security-tracker.debian.org/tracker/CVE-2026-32241  
                       freerdp | CVE-2026-55648   | https://security-tracker.debian.org/tracker/CVE-2026-55648  
                       freerdp | CVE-2026-137077  | https://security-tracker.debian.org/tracker/CVE-2026-137077 
                       freerdp | CVE-2026-27951   | https://security-tracker.debian.org/tracker/CVE-2026-27951  
                       freerdp | CVE-2026-27950   | https://security-tracker.debian.org/tracker/CVE-2026-27950  
                       freerdp | CVE-2026-91962   | https://security-tracker.debian.org/tracker/CVE-2026-91962  
                       freerdp | CVE-2026-91960   | https://security-tracker.debian.org/tracker/CVE-2026-91960  
                       freerdp | CVE-2026-91954   | https://security-tracker.debian.org/tracker/CVE-2026-91954  
                       freerdp | CVE-2026-91961   | https://security-tracker.debian.org/tracker/CVE-2026-91961  
                       freerdp | CVE-2026-91946   | https://security-tracker.debian.org/tracker/CVE-2026-91946  
                       freerdp | CVE-2026-91947   | https://security-tracker.debian.org/tracker/CVE-2026-91947  
                       freerdp | CVE-2026-91957   | https://security-tracker.debian.org/tracker/CVE-2026-91957  
                       freerdp | CVE-2026-91959   | https://security-tracker.debian.org/tracker/CVE-2026-91959  
                       freerdp | CVE-2026-91956   | https://security-tracker.debian.org/tracker/CVE-2026-91956  
                       freerdp | CVE-2026-91955   | https://security-tracker.debian.org/tracker/CVE-2026-91955  
                       freerdp | CVE-2026-91950   | https://security-tracker.debian.org/tracker/CVE-2026-91950  
                       freerdp | CVE-2026-91964   | https://security-tracker.debian.org/tracker/CVE-2026-91964  
                       freerdp | CVE-2026-91963   | https://security-tracker.debian.org/tracker/CVE-2026-91963  
                       freerdp | CVE-2026-91953   | https://security-tracker.debian.org/tracker/CVE-2026-91953  
                       freerdp | CVE-2026-22854   | https://security-tracker.debian.org/tracker/CVE-2026-22854  
                       freerdp | CVE-2026-22851   | https://security-tracker.debian.org/tracker/CVE-2026-22851  
                       freerdp | CVE-2026-22859   | https://security-tracker.debian.org/tracker/CVE-2026-22859  
                       freerdp | CVE-2026-22857   | https://security-tracker.debian.org/tracker/CVE-2026-22857  
                       freerdp | CVE-2026-22858   | https://security-tracker.debian.org/tracker/CVE-2026-22858  
                       freerdp | CVE-2026-22853   | https://security-tracker.debian.org/tracker/CVE-2026-22853  
                       freerdp | CVE-2026-22855   | https://security-tracker.debian.org/tracker/CVE-2026-22855  
                       freerdp | CVE-2026-22856   | https://security-tracker.debian.org/tracker/CVE-2026-22856  
                       freerdp | CVE-2026-22852   | https://security-tracker.debian.org/tracker/CVE-2026-22852  
                       freerdp | CVE-2026-145068  | https://security-tracker.debian.org/tracker/CVE-2026-145068 
                       freerdp | CVE-2026-145044  | https://security-tracker.debian.org/tracker/CVE-2026-145044 
                       freerdp | CVE-2026-145087  | https://security-tracker.debian.org/tracker/CVE-2026-145087 
                       freerdp | CVE-2026-145046  | https://security-tracker.debian.org/tracker/CVE-2026-145046 
                       freerdp | CVE-2026-145084  | https://security-tracker.debian.org/tracker/CVE-2026-145084 
                       freerdp | CVE-2026-145090  | https://security-tracker.debian.org/tracker/CVE-2026-145090 
                       freerdp | CVE-2026-145027  | https://security-tracker.debian.org/tracker/CVE-2026-145027 
                       freerdp | CVE-2026-109677  | https://security-tracker.debian.org/tracker/CVE-2026-109677 
                       freerdp | CVE-2026-137454  | https://security-tracker.debian.org/tracker/CVE-2026-137454 
                       freerdp | CVE-2026-137456  | https://security-tracker.debian.org/tracker/CVE-2026-137456 
                       freerdp | CVE-2026-137452  | https://security-tracker.debian.org/tracker/CVE-2026-137452 
                       freerdp | CVE-2026-137462  | https://security-tracker.debian.org/tracker/CVE-2026-137462 
                       freerdp | CVE-2026-137455  | https://security-tracker.debian.org/tracker/CVE-2026-137455 
                       freerdp | CVE-2026-137453  | https://security-tracker.debian.org/tracker/CVE-2026-137453 
                       freerdp | CVE-2026-137459  | https://security-tracker.debian.org/tracker/CVE-2026-137459 
                       freerdp | CVE-2026-68579   | https://security-tracker.debian.org/tracker/CVE-2026-68579  
                       freerdp | CVE-2026-68580   | https://security-tracker.debian.org/tracker/CVE-2026-68580  
                       freerdp | CVE-2026-110832  | https://security-tracker.debian.org/tracker/CVE-2026-110832 
                       freerdp | CVE-2026-110837  | https://security-tracker.debian.org/tracker/CVE-2026-110837 
                       freerdp | CVE-2026-110834  | https://security-tracker.debian.org/tracker/CVE-2026-110834 
                       freerdp | CVE-2026-110830  | https://security-tracker.debian.org/tracker/CVE-2026-110830 
                       freerdp | CVE-2026-67288   | https://security-tracker.debian.org/tracker/CVE-2026-67288  
                       freerdp | CVE-2026-67290   | https://security-tracker.debian.org/tracker/CVE-2026-67290  
                       freerdp | CVE-2026-67294   | https://security-tracker.debian.org/tracker/CVE-2026-67294  
                       freerdp | CVE-2026-67289   | https://security-tracker.debian.org/tracker/CVE-2026-67289  
                       freerdp | CVE-2026-67293   | https://security-tracker.debian.org/tracker/CVE-2026-67293  
                       freerdp | CVE-2026-67296   | https://security-tracker.debian.org/tracker/CVE-2026-67296  
                       freerdp | CVE-2026-67295   | https://security-tracker.debian.org/tracker/CVE-2026-67295  
                       freerdp | CVE-2026-67299   | https://security-tracker.debian.org/tracker/CVE-2026-67299  
                       freerdp | CVE-2026-67298   | https://security-tracker.debian.org/tracker/CVE-2026-67298  
                       freerdp | CVE-2026-67291   | https://security-tracker.debian.org/tracker/CVE-2026-67291  
                       freerdp | CVE-2026-67297   | https://security-tracker.debian.org/tracker/CVE-2026-67297  
                       freerdp | CVE-2026-67292   | https://security-tracker.debian.org/tracker/CVE-2026-67292  
                       freerdp | CVE-2026-29775   | https://security-tracker.debian.org/tracker/CVE-2026-29775  
                       freerdp | CVE-2026-29776   | https://security-tracker.debian.org/tracker/CVE-2026-29776  
                       freerdp | CVE-2026-29774   | https://security-tracker.debian.org/tracker/CVE-2026-29774  
                       freerdp | CVE-2026-64624   | https://security-tracker.debian.org/tracker/CVE-2026-64624  
                       freerdp | CVE-2026-64620   | https://security-tracker.debian.org/tracker/CVE-2026-64620  
                       freerdp | CVE-2026-31897   | https://security-tracker.debian.org/tracker/CVE-2026-31897  
                       freerdp | CVE-2026-31885   | https://security-tracker.debian.org/tracker/CVE-2026-31885  
                       freerdp | CVE-2026-31883   | https://security-tracker.debian.org/tracker/CVE-2026-31883  
                       freerdp | CVE-2026-31806   | https://security-tracker.debian.org/tracker/CVE-2026-31806  
                       freerdp | CVE-2026-31884   | https://security-tracker.debian.org/tracker/CVE-2026-31884  
                       freerdp | CVE-2026-27015   | https://security-tracker.debian.org/tracker/CVE-2026-27015  
                       freerdp | CVE-2026-33995   | https://security-tracker.debian.org/tracker/CVE-2026-33995  
                       freerdp | CVE-2026-33986   | https://security-tracker.debian.org/tracker/CVE-2026-33986  
                       freerdp | CVE-2026-33983   | https://security-tracker.debian.org/tracker/CVE-2026-33983  
                       freerdp | CVE-2026-33985   | https://security-tracker.debian.org/tracker/CVE-2026-33985  
                       freerdp | CVE-2026-33987   | https://security-tracker.debian.org/tracker/CVE-2026-33987  
                       freerdp | CVE-2026-33977   | https://security-tracker.debian.org/tracker/CVE-2026-33977  
                       freerdp | CVE-2026-33984   | https://security-tracker.debian.org/tracker/CVE-2026-33984  
                       freerdp | CVE-2026-33952   | https://security-tracker.debian.org/tracker/CVE-2026-33952  
                       freerdp | CVE-2026-33982   | https://security-tracker.debian.org/tracker/CVE-2026-33982  
                       freerdp | CVE-2026-40254   | https://security-tracker.debian.org/tracker/CVE-2026-40254  
                       freerdp | CVE-2026-55191   | https://security-tracker.debian.org/tracker/CVE-2026-55191  
                       freerdp | CVE-2026-55192   | https://security-tracker.debian.org/tracker/CVE-2026-55192  
                       freerdp | CVE-2026-55193   | https://security-tracker.debian.org/tracker/CVE-2026-55193  
                       freerdp | CVE-2026-55194   | https://security-tracker.debian.org/tracker/CVE-2026-55194  
                       freerdp | CVE-2026-26271   | https://security-tracker.debian.org/tracker/CVE-2026-26271  
                       freerdp | CVE-2026-24491   | https://security-tracker.debian.org/tracker/CVE-2026-24491  
                       freerdp | CVE-2026-57157   | https://security-tracker.debian.org/tracker/CVE-2026-57157  
                       freerdp | CVE-2026-57156   | https://security-tracker.debian.org/tracker/CVE-2026-57156  
                       freerdp | CVE-2026-40033   | https://security-tracker.debian.org/tracker/CVE-2026-40033  
                       freerdp | CVE-2026-26986   | https://security-tracker.debian.org/tracker/CVE-2026-26986  
                       freerdp | CVE-2026-26965   | https://security-tracker.debian.org/tracker/CVE-2026-26965  
                       freerdp | CVE-2026-26955   | https://security-tracker.debian.org/tracker/CVE-2026-26955  
                       freerdp | CVE-2026-121411  | https://security-tracker.debian.org/tracker/CVE-2026-121411 
                       freerdp | CVE-2026-121406  | https://security-tracker.debian.org/tracker/CVE-2026-121406 
                       freerdp | CVE-2026-121407  | https://security-tracker.debian.org/tracker/CVE-2026-121407 
                       freerdp | CVE-2026-121408  | https://security-tracker.debian.org/tracker/CVE-2026-121408 
                       freerdp | CVE-2026-121409  | https://security-tracker.debian.org/tracker/CVE-2026-121409 
                       freerdp | CVE-2026-121403  | https://security-tracker.debian.org/tracker/CVE-2026-121403 
                       freerdp | CVE-2026-121405  | https://security-tracker.debian.org/tracker/CVE-2026-121405 
                       freerdp | CVE-2026-121404  | https://security-tracker.debian.org/tracker/CVE-2026-121404 
                       freerdp | CVE-2026-121401  | https://security-tracker.debian.org/tracker/CVE-2026-121401 
                       freerdp | CVE-2026-121402  | https://security-tracker.debian.org/tracker/CVE-2026-121402 
                       freerdp | CVE-2026-121410  | https://security-tracker.debian.org/tracker/CVE-2026-121410 
                       freerdp | CVE-2026-121400  | https://security-tracker.debian.org/tracker/CVE-2026-121400 
                       freerdp | CVE-2026-56297   | https://security-tracker.debian.org/tracker/CVE-2026-56297  
                       freerdp | CVE-2026-24677   | https://security-tracker.debian.org/tracker/CVE-2026-24677  
                       freerdp | CVE-2026-24678   | https://security-tracker.debian.org/tracker/CVE-2026-24678  
                       freerdp | CVE-2026-24680   | https://security-tracker.debian.org/tracker/CVE-2026-24680  
                       freerdp | CVE-2026-45700   | https://security-tracker.debian.org/tracker/CVE-2026-45700  
                       freerdp | CVE-2026-111373  | https://security-tracker.debian.org/tracker/CVE-2026-111373 
                       freerdp | CVE-2026-111382  | https://security-tracker.debian.org/tracker/CVE-2026-111382 
                       freerdp | CVE-2026-111381  | https://security-tracker.debian.org/tracker/CVE-2026-111381 
                       freerdp | CVE-2026-111379  | https://security-tracker.debian.org/tracker/CVE-2026-111379 
                       freerdp | CVE-2026-111377  | https://security-tracker.debian.org/tracker/CVE-2026-111377 
                       freerdp | CVE-2026-67306   | https://security-tracker.debian.org/tracker/CVE-2026-67306  
                       freerdp | CVE-2026-67303   | https://security-tracker.debian.org/tracker/CVE-2026-67303  
                       freerdp | CVE-2026-67301   | https://security-tracker.debian.org/tracker/CVE-2026-67301  
                       freerdp | CVE-2026-67304   | https://security-tracker.debian.org/tracker/CVE-2026-67304  
                       freerdp | CVE-2026-67300   | https://security-tracker.debian.org/tracker/CVE-2026-67300  
                       freerdp | CVE-2026-67305   | https://security-tracker.debian.org/tracker/CVE-2026-67305  
                       freerdp | CVE-2026-67302   | https://security-tracker.debian.org/tracker/CVE-2026-67302  
                       freerdp | CVE-2026-125394  | https://security-tracker.debian.org/tracker/CVE-2026-125394 
                       freerdp | CVE-2026-109247  | https://security-tracker.debian.org/tracker/CVE-2026-109247 
                       freerdp | CVE-2026-109254  | https://security-tracker.debian.org/tracker/CVE-2026-109254 
                       freerdp | CVE-2026-109242  | https://security-tracker.debian.org/tracker/CVE-2026-109242 
                       freerdp | CVE-2026-109241  | https://security-tracker.debian.org/tracker/CVE-2026-109241 
                       freerdp | CVE-2026-109244  | https://security-tracker.debian.org/tracker/CVE-2026-109244 
                       freerdp | CVE-2026-109251  | https://security-tracker.debian.org/tracker/CVE-2026-109251 
                       freerdp | CVE-2026-109246  | https://security-tracker.debian.org/tracker/CVE-2026-109246 
                       freerdp | CVE-2026-85090   | https://security-tracker.debian.org/tracker/CVE-2026-85090  
                       freerdp | CVE-2026-55827   | https://security-tracker.debian.org/tracker/CVE-2026-55827  
                       freerdp | CVE-2026-23883   | https://security-tracker.debian.org/tracker/CVE-2026-23883  
                       freerdp | CVE-2026-23884   | https://security-tracker.debian.org/tracker/CVE-2026-23884  
                       freerdp | CVE-2026-114047  | https://security-tracker.debian.org/tracker/CVE-2026-114047 
                       freerdp | CVE-2026-114043  | https://security-tracker.debian.org/tracker/CVE-2026-114043 
                       freerdp | CVE-2026-114044  | https://security-tracker.debian.org/tracker/CVE-2026-114044 
                       freerdp | CVE-2026-114045  | https://security-tracker.debian.org/tracker/CVE-2026-114045 
                       freerdp | CVE-2026-44422   | https://security-tracker.debian.org/tracker/CVE-2026-44422  
                       freerdp | CVE-2026-44420   | https://security-tracker.debian.org/tracker/CVE-2026-44420  
                       freerdp | CVE-2026-44421   | https://security-tracker.debian.org/tracker/CVE-2026-44421  
                       freerdp | CVE-2026-23732   | https://security-tracker.debian.org/tracker/CVE-2026-23732  
                       freerdp | CVE-2026-121386  | https://security-tracker.debian.org/tracker/CVE-2026-121386 
                       freerdp | CVE-2026-121392  | https://security-tracker.debian.org/tracker/CVE-2026-121392 
                       freerdp | CVE-2026-121387  | https://security-tracker.debian.org/tracker/CVE-2026-121387 
                       freerdp | CVE-2026-121399  | https://security-tracker.debian.org/tracker/CVE-2026-121399 
                       freerdp | CVE-2026-121397  | https://security-tracker.debian.org/tracker/CVE-2026-121397 
                       freerdp | CVE-2026-121398  | https://security-tracker.debian.org/tracker/CVE-2026-121398 
                       freerdp | CVE-2026-73242   | https://security-tracker.debian.org/tracker/CVE-2026-73242  
                       freerdp | CVE-2026-73241   | https://security-tracker.debian.org/tracker/CVE-2026-73241  
                       freerdp | CVE-2026-109941  | https://security-tracker.debian.org/tracker/CVE-2026-109941 
                       freerdp | CVE-2026-109942  | https://security-tracker.debian.org/tracker/CVE-2026-109942 
                       freerdp | CVE-2026-63633   | https://security-tracker.debian.org/tracker/CVE-2026-63633  
                       freerdp | CVE-2026-63652   | https://security-tracker.debian.org/tracker/CVE-2026-63652  
                       freerdp | CVE-2026-63117   | https://security-tracker.debian.org/tracker/CVE-2026-63117  
                       freerdp | CVE-2026-134763  | https://security-tracker.debian.org/tracker/CVE-2026-134763 
                       freerdp | CVE-2026-66401   | https://security-tracker.debian.org/tracker/CVE-2026-66401  
                       freerdp | CVE-2026-66402   | https://security-tracker.debian.org/tracker/CVE-2026-66402  
                       freerdp | CVE-2026-55564   | https://security-tracker.debian.org/tracker/CVE-2026-55564  
                       freerdp | CVE-2026-25959   | https://security-tracker.debian.org/tracker/CVE-2026-25959  
                       freerdp | CVE-2026-25954   | https://security-tracker.debian.org/tracker/CVE-2026-25954  
                       freerdp | CVE-2026-25952   | https://security-tracker.debian.org/tracker/CVE-2026-25952  
                       freerdp | CVE-2026-25942   | https://security-tracker.debian.org/tracker/CVE-2026-25942  
                       freerdp | CVE-2026-25955   | https://security-tracker.debian.org/tracker/CVE-2026-25955  
                       freerdp | CVE-2026-25997   | https://security-tracker.debian.org/tracker/CVE-2026-25997  
                       freerdp | CVE-2026-25953   | https://security-tracker.debian.org/tracker/CVE-2026-25953  
                       freerdp | CVE-2026-121963  | https://security-tracker.debian.org/tracker/CVE-2026-121963 
                       freerdp | CVE-2026-121955  | https://security-tracker.debian.org/tracker/CVE-2026-121955 
                       freerdp | CVE-2026-121950  | https://security-tracker.debian.org/tracker/CVE-2026-121950 
                       freerdp | CVE-2026-121957  | https://security-tracker.debian.org/tracker/CVE-2026-121957 
                       freerdp | CVE-2026-121964  | https://security-tracker.debian.org/tracker/CVE-2026-121964 
                       freerdp | CVE-2026-121956  | https://security-tracker.debian.org/tracker/CVE-2026-121956 
                       freerdp | CVE-2026-121959  | https://security-tracker.debian.org/tracker/CVE-2026-121959 
                       freerdp | CVE-2026-121961  | https://security-tracker.debian.org/tracker/CVE-2026-121961 
                       freerdp | CVE-2026-121958  | https://security-tracker.debian.org/tracker/CVE-2026-121958 
                       freerdp | CVE-2026-121962  | https://security-tracker.debian.org/tracker/CVE-2026-121962 
                       freerdp | CVE-2026-121952  | https://security-tracker.debian.org/tracker/CVE-2026-121952 
                       freerdp | CVE-2026-121953  | https://security-tracker.debian.org/tracker/CVE-2026-121953 
                       freerdp | CVE-2026-121954  | https://security-tracker.debian.org/tracker/CVE-2026-121954 
                       freerdp | CVE-2026-121960  | https://security-tracker.debian.org/tracker/CVE-2026-121960 
                gcc-bare-metal | CVE-2023-4039    | https://security-tracker.debian.org/tracker/CVE-2023-4039   
                          gdal | CVE-2026-49014   | https://security-tracker.debian.org/tracker/CVE-2026-49014  
                          gdal | CVE-2026-8088    | https://security-tracker.debian.org/tracker/CVE-2026-8088   
                          gdal | CVE-2026-8087    | https://security-tracker.debian.org/tracker/CVE-2026-8087   
                          gdal | CVE-2026-8084    | https://security-tracker.debian.org/tracker/CVE-2026-8084   
                          gdal | CVE-2026-8086    | https://security-tracker.debian.org/tracker/CVE-2026-8086   
                          gdal | CVE-2026-8212    | https://security-tracker.debian.org/tracker/CVE-2026-8212   
                          gdal | CVE-2026-8213    | https://security-tracker.debian.org/tracker/CVE-2026-8213   
                    gdk-pixbuf | CVE-2026-5201    | https://security-tracker.debian.org/tracker/CVE-2026-5201   
                         glibc | CVE-2026-5435    | https://security-tracker.debian.org/tracker/CVE-2026-5435   
                         glibc | CVE-2026-6238    | https://security-tracker.debian.org/tracker/CVE-2026-6238   
                         gnupg | CVE-2006-3082    | https://security-tracker.debian.org/tracker/CVE-2006-3082   
                         gnupg | CVE-2011-2207    | https://security-tracker.debian.org/tracker/CVE-2011-2207   
                         gnupg | CVE-2015-1606    | https://security-tracker.debian.org/tracker/CVE-2015-1606   
                         gnupg | CVE-2018-12020   | https://security-tracker.debian.org/tracker/CVE-2018-12020  
                         gnupg | CVE-2019-13050   | https://security-tracker.debian.org/tracker/CVE-2019-13050  
                         gnupg | CVE-2019-14855   | https://security-tracker.debian.org/tracker/CVE-2019-14855  
                         gnupg | CVE-2022-34903   | https://security-tracker.debian.org/tracker/CVE-2022-34903  
                         gnupg | CVE-2025-30258   | https://security-tracker.debian.org/tracker/CVE-2025-30258  
                         gnupg | CVE-2025-68973   | https://security-tracker.debian.org/tracker/CVE-2025-68973  
                         gnupg | CVE-2025-68972   | https://security-tracker.debian.org/tracker/CVE-2025-68972  
             gst1-plugins-good | CVE-2026-46470   | https://security-tracker.debian.org/tracker/CVE-2026-46470  
             gst1-plugins-good | CVE-2026-46469   | https://security-tracker.debian.org/tracker/CVE-2026-46469  
                    gstreamer1 | CVE-2025-47183   | https://security-tracker.debian.org/tracker/CVE-2025-47183  
                    gstreamer1 | CVE-2025-3887    | https://security-tracker.debian.org/tracker/CVE-2025-3887   
                    gstreamer1 | CVE-2025-47219   | https://security-tracker.debian.org/tracker/CVE-2025-47219  
                    gstreamer1 | CVE-2025-2759    | https://security-tracker.debian.org/tracker/CVE-2025-2759   
                    gstreamer1 | CVE-2025-47808   | https://security-tracker.debian.org/tracker/CVE-2025-47808  
                    gstreamer1 | CVE-2025-47806   | https://security-tracker.debian.org/tracker/CVE-2025-47806  
                    gstreamer1 | CVE-2025-47807   | https://security-tracker.debian.org/tracker/CVE-2025-47807  
                    gstreamer1 | CVE-2026-73433   | https://security-tracker.debian.org/tracker/CVE-2026-73433  
                    gstreamer1 | CVE-2026-73434   | https://security-tracker.debian.org/tracker/CVE-2026-73434  
                    gstreamer1 | CVE-2026-1940    | https://security-tracker.debian.org/tracker/CVE-2026-1940   
                    gstreamer1 | CVE-2026-2921    | https://security-tracker.debian.org/tracker/CVE-2026-2921   
                    gstreamer1 | CVE-2026-2923    | https://security-tracker.debian.org/tracker/CVE-2026-2923   
                    gstreamer1 | CVE-2026-2920    | https://security-tracker.debian.org/tracker/CVE-2026-2920   
                    gstreamer1 | CVE-2026-2922    | https://security-tracker.debian.org/tracker/CVE-2026-2922   
                    gstreamer1 | CVE-2026-18299   | https://security-tracker.debian.org/tracker/CVE-2026-18299  
                    gstreamer1 | CVE-2026-18297   | https://security-tracker.debian.org/tracker/CVE-2026-18297  
                    gstreamer1 | CVE-2026-18296   | https://security-tracker.debian.org/tracker/CVE-2026-18296  
                    gstreamer1 | CVE-2026-18298   | https://security-tracker.debian.org/tracker/CVE-2026-18298  
                    gstreamer1 | CVE-2026-18295   | https://security-tracker.debian.org/tracker/CVE-2026-18295  
                    gstreamer1 | CVE-2026-3081    | https://security-tracker.debian.org/tracker/CVE-2026-3081   
                    gstreamer1 | CVE-2026-3084    | https://security-tracker.debian.org/tracker/CVE-2026-3084   
                    gstreamer1 | CVE-2026-3085    | https://security-tracker.debian.org/tracker/CVE-2026-3085   
                    gstreamer1 | CVE-2026-3083    | https://security-tracker.debian.org/tracker/CVE-2026-3083   
                    gstreamer1 | CVE-2026-3086    | https://security-tracker.debian.org/tracker/CVE-2026-3086   
                    gstreamer1 | CVE-2026-3082    | https://security-tracker.debian.org/tracker/CVE-2026-3082   
                         hplip | CVE-2025-43023   | https://security-tracker.debian.org/tracker/CVE-2025-43023  
                         hplip | CVE-2026-91101   | https://security-tracker.debian.org/tracker/CVE-2026-91101  
                         hplip | CVE-2026-91102   | https://security-tracker.debian.org/tracker/CVE-2026-91102  
                         hplip | CVE-2026-91105   | https://security-tracker.debian.org/tracker/CVE-2026-91105  
                         hplip | CVE-2026-91106   | https://security-tracker.debian.org/tracker/CVE-2026-91106  
                         hplip | CVE-2026-91103   | https://security-tracker.debian.org/tracker/CVE-2026-91103  
                         hplip | CVE-2026-91104   | https://security-tracker.debian.org/tracker/CVE-2026-91104  
                         hplip | CVE-2026-91100   | https://security-tracker.debian.org/tracker/CVE-2026-91100  
                         hplip | CVE-2026-91099   | https://security-tracker.debian.org/tracker/CVE-2026-91099  
                         hplip | CVE-2026-91098   | https://security-tracker.debian.org/tracker/CVE-2026-91098  
                         hplip | CVE-2026-91097   | https://security-tracker.debian.org/tracker/CVE-2026-91097  
                         hplip | CVE-2026-8632    | https://security-tracker.debian.org/tracker/CVE-2026-8632   
                         hplip | CVE-2026-8631    | https://security-tracker.debian.org/tracker/CVE-2026-8631   
                   imagemagick | CVE-2017-5506    | https://security-tracker.debian.org/tracker/CVE-2017-5506   
                         jhead | CVE-2025-44906   | https://security-tracker.debian.org/tracker/CVE-2025-44906  
                        libidn | CVE-2026-57053   | https://security-tracker.debian.org/tracker/CVE-2026-57053  
                       libkrb5 | CVE-2026-40355   | https://security-tracker.debian.org/tracker/CVE-2026-40355  
                       libkrb5 | CVE-2026-40356   | https://security-tracker.debian.org/tracker/CVE-2026-40356  
                        libmad | CVE-2018-7263    | https://security-tracker.debian.org/tracker/CVE-2018-7263   
                      libpjsip | CVE-2026-57163   | https://security-tracker.debian.org/tracker/CVE-2026-57163  
                      libpjsip | CVE-2026-57162   | https://security-tracker.debian.org/tracker/CVE-2026-57162  
                      libpjsip | CVE-2026-57160   | https://security-tracker.debian.org/tracker/CVE-2026-57160  
                      libpjsip | CVE-2026-57164   | https://security-tracker.debian.org/tracker/CVE-2026-57164  
                      libpjsip | CVE-2026-57161   | https://security-tracker.debian.org/tracker/CVE-2026-57161  
                      libpjsip | CVE-2026-57166   | https://security-tracker.debian.org/tracker/CVE-2026-57166  
                      libpjsip | CVE-2026-57159   | https://security-tracker.debian.org/tracker/CVE-2026-57159  
                      libpjsip | CVE-2026-57165   | https://security-tracker.debian.org/tracker/CVE-2026-57165  
                      libpjsip | CVE-2026-84975   | https://security-tracker.debian.org/tracker/CVE-2026-84975  
                      libpjsip | CVE-2026-77396   | https://security-tracker.debian.org/tracker/CVE-2026-77396  
                      libplist | CVE-2017-5834    | https://security-tracker.debian.org/tracker/CVE-2017-5834   
                      libplist | CVE-2017-5836    | https://security-tracker.debian.org/tracker/CVE-2017-5836   
                      libplist | CVE-2017-5835    | https://security-tracker.debian.org/tracker/CVE-2017-5835   
                        libraw | CVE-2026-5342    | https://security-tracker.debian.org/tracker/CVE-2026-5342   
                        libraw | CVE-2026-5318    | https://security-tracker.debian.org/tracker/CVE-2026-5318   
                    libsndfile | CVE-2024-50613   | https://security-tracker.debian.org/tracker/CVE-2024-50613  
                    libsndfile | CVE-2025-52194   | https://security-tracker.debian.org/tracker/CVE-2025-52194  
                    libsndfile | CVE-2025-56226   | https://security-tracker.debian.org/tracker/CVE-2025-56226  
                    libsndfile | CVE-2026-37555   | https://security-tracker.debian.org/tracker/CVE-2026-37555  
                       libsolv | CVE-2026-9150    | https://security-tracker.debian.org/tracker/CVE-2026-9150   
                       libsolv | CVE-2026-9149    | https://security-tracker.debian.org/tracker/CVE-2026-9149   
                       libsoup | CVE-2026-102560  | https://security-tracker.debian.org/tracker/CVE-2026-102560 
                       libsoup | CVE-2026-102558  | https://security-tracker.debian.org/tracker/CVE-2026-102558 
                       libsoup | CVE-2026-102555  | https://security-tracker.debian.org/tracker/CVE-2026-102555 
                       libsoup | CVE-2026-102556  | https://security-tracker.debian.org/tracker/CVE-2026-102556 
                       libsoup | CVE-2026-102559  | https://security-tracker.debian.org/tracker/CVE-2026-102559 
                       libsoup | CVE-2026-102557  | https://security-tracker.debian.org/tracker/CVE-2026-102557 
                       libssh2 | CVE-2026-58051   | https://security-tracker.debian.org/tracker/CVE-2026-58051  
                       libssh2 | CVE-2026-58050   | https://security-tracker.debian.org/tracker/CVE-2026-58050  
                    libtorrent | CVE-2016-5301    | https://security-tracker.debian.org/tracker/CVE-2016-5301   
                        libucl | CVE-2025-6499    | https://security-tracker.debian.org/tracker/CVE-2025-6499   
                        libucl | CVE-2026-0708    | https://security-tracker.debian.org/tracker/CVE-2026-0708   
                       libvips | CVE-2026-35590   | https://security-tracker.debian.org/tracker/CVE-2026-35590  
                       libvips | CVE-2026-35591   | https://security-tracker.debian.org/tracker/CVE-2026-35591  
                       libvips | CVE-2026-3146    | https://security-tracker.debian.org/tracker/CVE-2026-3146   
                       libvips | CVE-2026-3147    | https://security-tracker.debian.org/tracker/CVE-2026-3147   
                       libvips | CVE-2026-3145    | https://security-tracker.debian.org/tracker/CVE-2026-3145   
                       libvips | CVE-2026-33328   | https://security-tracker.debian.org/tracker/CVE-2026-33328  
                       libvips | CVE-2026-33327   | https://security-tracker.debian.org/tracker/CVE-2026-33327  
                       libvips | CVE-2026-2913    | https://security-tracker.debian.org/tracker/CVE-2026-2913   
                       libvirt | CVE-2024-2496    | https://security-tracker.debian.org/tracker/CVE-2024-2496   
                     llama-cpp | CVE-2026-107183  | https://security-tracker.debian.org/tracker/CVE-2026-107183 
                     llama-cpp | CVE-2026-119052  | https://security-tracker.debian.org/tracker/CVE-2026-119052 
                         lrzip | CVE-2025-9396    | https://security-tracker.debian.org/tracker/CVE-2025-9396   
                         lrzip | CVE-2025-15570   | https://security-tracker.debian.org/tracker/CVE-2025-15570  
                         lrzip | CVE-2025-15571   | https://security-tracker.debian.org/tracker/CVE-2025-15571  
                           lua | CVE-2014-5461    | https://security-tracker.debian.org/tracker/CVE-2014-5461   
                           lua | CVE-2021-43519   | https://security-tracker.debian.org/tracker/CVE-2021-43519  
                           lxc | CVE-2026-39402   | https://security-tracker.debian.org/tracker/CVE-2026-39402  
                       mariadb | CVE-2026-97380   | https://security-tracker.debian.org/tracker/CVE-2026-97380  
                       mariadb | CVE-2026-92262   | https://security-tracker.debian.org/tracker/CVE-2026-92262  
                       mariadb | CVE-2026-85745   | https://security-tracker.debian.org/tracker/CVE-2026-85745  
                       mariadb | CVE-2026-85746   | https://security-tracker.debian.org/tracker/CVE-2026-85746  
                       mariadb | CVE-2026-85985   | https://security-tracker.debian.org/tracker/CVE-2026-85985  
                       mariadb | CVE-2026-86047   | https://security-tracker.debian.org/tracker/CVE-2026-86047  
                       mariadb | CVE-2026-107822  | https://security-tracker.debian.org/tracker/CVE-2026-107822 
                       mariadb | CVE-2026-107823  | https://security-tracker.debian.org/tracker/CVE-2026-107823 
                       mariadb | CVE-2026-107814  | https://security-tracker.debian.org/tracker/CVE-2026-107814 
                       mariadb | CVE-2026-107816  | https://security-tracker.debian.org/tracker/CVE-2026-107816 
                       mariadb | CVE-2026-107818  | https://security-tracker.debian.org/tracker/CVE-2026-107818 
                       mariadb | CVE-2026-107817  | https://security-tracker.debian.org/tracker/CVE-2026-107817 
                       mariadb | CVE-2026-107815  | https://security-tracker.debian.org/tracker/CVE-2026-107815 
                       mariadb | CVE-2026-107821  | https://security-tracker.debian.org/tracker/CVE-2026-107821 
                      minetest | CVE-2026-41196   | https://security-tracker.debian.org/tracker/CVE-2026-41196  
                      minidlna | CVE-2023-47430   | https://security-tracker.debian.org/tracker/CVE-2023-47430  
                  modsecurity2 | CVE-2026-52747   | https://security-tracker.debian.org/tracker/CVE-2026-52747  
                  modsecurity2 | CVE-2026-30923   | https://security-tracker.debian.org/tracker/CVE-2026-30923  
                         mp4v2 | CVE-2023-33719   | https://security-tracker.debian.org/tracker/CVE-2023-33719  
                         mp4v2 | CVE-2023-33716   | https://security-tracker.debian.org/tracker/CVE-2023-33716  
                         mupdf | CVE-2025-71382   | https://security-tracker.debian.org/tracker/CVE-2025-71382  
                         mupdf | CVE-2025-46206   | https://security-tracker.debian.org/tracker/CVE-2025-46206  
                         mupdf | CVE-2026-7233    | https://security-tracker.debian.org/tracker/CVE-2026-7233   
                         mupdf | CVE-2026-40505   | https://security-tracker.debian.org/tracker/CVE-2026-40505  
                          mutt | CVE-2011-1429    | https://security-tracker.debian.org/tracker/CVE-2011-1429   
                       netdata | CVE-2025-71385   | https://security-tracker.debian.org/tracker/CVE-2025-71385  
                          ogre | CVE-2025-11017   | https://security-tracker.debian.org/tracker/CVE-2025-11017  
                          ogre | CVE-2025-11014   | https://security-tracker.debian.org/tracker/CVE-2025-11014  
                    open-iscsi | CVE-2020-13987   | https://security-tracker.debian.org/tracker/CVE-2020-13987  
                      opendoas | CVE-2023-28339   | https://security-tracker.debian.org/tracker/CVE-2023-28339  
                openfpgaloader | CVE-2026-35170   | https://security-tracker.debian.org/tracker/CVE-2026-35170  
                openfpgaloader | CVE-2026-35176   | https://security-tracker.debian.org/tracker/CVE-2026-35176  
                       openssh | CVE-2007-2768    | https://security-tracker.debian.org/tracker/CVE-2007-2768   
                       openssh | CVE-2008-3844    | https://security-tracker.debian.org/tracker/CVE-2008-3844   
                       openssh | CVE-2023-51767   | https://security-tracker.debian.org/tracker/CVE-2023-51767  
                   openvmtools | CVE-2014-4199    | https://security-tracker.debian.org/tracker/CVE-2014-4199   
                   openvmtools | CVE-2014-4200    | https://security-tracker.debian.org/tracker/CVE-2014-4200   
                         p7zip | CVE-2017-17969   | https://security-tracker.debian.org/tracker/CVE-2017-17969  
                         p7zip | CVE-2018-5996    | https://security-tracker.debian.org/tracker/CVE-2018-5996   
                        parsec | CVE-2018-6651    | https://security-tracker.debian.org/tracker/CVE-2018-6651   
                        parsec | CVE-2023-37250   | https://security-tracker.debian.org/tracker/CVE-2023-37250  
       perl-lwp-protocol-https | CVE-2014-3230    | https://security-tracker.debian.org/tracker/CVE-2014-3230   
                           php | CVE-2007-3205    | https://security-tracker.debian.org/tracker/CVE-2007-3205   
                        podman | CVE-2022-2989    | https://security-tracker.debian.org/tracker/CVE-2022-2989   
                        podman | CVE-2026-57231   | https://security-tracker.debian.org/tracker/CVE-2026-57231  
                        podman | CVE-2026-55686   | https://security-tracker.debian.org/tracker/CVE-2026-55686  
                       prosody | CVE-2026-43506   | https://security-tracker.debian.org/tracker/CVE-2026-43506  
                       prosody | CVE-2026-43504   | https://security-tracker.debian.org/tracker/CVE-2026-43504  
                       prosody | CVE-2026-43505   | https://security-tracker.debian.org/tracker/CVE-2026-43505  
                       prosody | CVE-2026-43507   | https://security-tracker.debian.org/tracker/CVE-2026-43507  
                proxychains-ng | CVE-2025-34451   | https://security-tracker.debian.org/tracker/CVE-2025-34451  
                     python-py | CVE-2022-42969   | https://security-tracker.debian.org/tracker/CVE-2022-42969  
                          qemu | CVE-2021-20255   | https://security-tracker.debian.org/tracker/CVE-2021-20255  
                          qemu | CVE-2023-1386    | https://security-tracker.debian.org/tracker/CVE-2023-1386   
                        ranger | CVE-2024-55532   | https://security-tracker.debian.org/tracker/CVE-2024-55532  
                        ranger | CVE-2025-59059   | https://security-tracker.debian.org/tracker/CVE-2025-59059  
                        ranger | CVE-2025-59060   | https://security-tracker.debian.org/tracker/CVE-2025-59060  
                        ranger | CVE-2026-65948   | https://security-tracker.debian.org/tracker/CVE-2026-65948  
                        ranger | CVE-2026-65945   | https://security-tracker.debian.org/tracker/CVE-2026-65945  
                        ranger | CVE-2026-65942   | https://security-tracker.debian.org/tracker/CVE-2026-65942  
                        ranger | CVE-2026-28672   | https://security-tracker.debian.org/tracker/CVE-2026-28672  
                        ranger | CVE-2026-42537   | https://security-tracker.debian.org/tracker/CVE-2026-42537  
                        ranger | CVE-2026-40920   | https://security-tracker.debian.org/tracker/CVE-2026-40920  
                        ranger | CVE-2026-55799   | https://security-tracker.debian.org/tracker/CVE-2026-55799  
                        ranger | CVE-2026-55814   | https://security-tracker.debian.org/tracker/CVE-2026-55814  
                        ranger | CVE-2026-44416   | https://security-tracker.debian.org/tracker/CVE-2026-44416  
                        ranger | CVE-2026-32227   | https://security-tracker.debian.org/tracker/CVE-2026-32227  
                       rsyslog | CVE-2026-129837  | https://security-tracker.debian.org/tracker/CVE-2026-129837 
                        samba4 | CVE-2011-2411    | https://security-tracker.debian.org/tracker/CVE-2011-2411   
                           sdl | CVE-2019-7575    | https://security-tracker.debian.org/tracker/CVE-2019-7575   
                           sdl | CVE-2019-7573    | https://security-tracker.debian.org/tracker/CVE-2019-7573   
                           sdl | CVE-2019-7574    | https://security-tracker.debian.org/tracker/CVE-2019-7574   
                           sdl | CVE-2019-7576    | https://security-tracker.debian.org/tracker/CVE-2019-7576   
                           sdl | CVE-2019-7578    | https://security-tracker.debian.org/tracker/CVE-2019-7578   
                           sdl | CVE-2019-7572    | https://security-tracker.debian.org/tracker/CVE-2019-7572   
                           sdl | CVE-2019-7577    | https://security-tracker.debian.org/tracker/CVE-2019-7577   
                           sdl | CVE-2019-7637    | https://security-tracker.debian.org/tracker/CVE-2019-7637   
                           sdl | CVE-2019-7636    | https://security-tracker.debian.org/tracker/CVE-2019-7636   
                           sdl | CVE-2019-7635    | https://security-tracker.debian.org/tracker/CVE-2019-7635   
                           sdl | CVE-2019-7638    | https://security-tracker.debian.org/tracker/CVE-2019-7638   
                           sdl | CVE-2019-14906   | https://security-tracker.debian.org/tracker/CVE-2019-14906  
                           sdl | CVE-2019-13616   | https://security-tracker.debian.org/tracker/CVE-2019-13616  
                    sdl2_image | CVE-2026-35444   | https://security-tracker.debian.org/tracker/CVE-2026-35444  
                     sdl_image | CVE-2026-35444   | https://security-tracker.debian.org/tracker/CVE-2026-35444  
                         smack | CVE-2014-0364    | https://security-tracker.debian.org/tracker/CVE-2014-0364   
                         smack | CVE-2014-0363    | https://security-tracker.debian.org/tracker/CVE-2014-0363   
                         smack | CVE-2016-10027   | https://security-tracker.debian.org/tracker/CVE-2016-10027  
                        sqlite | CVE-2026-119586  | https://security-tracker.debian.org/tracker/CVE-2026-119586 
                    strongswan | CVE-2026-78132   | https://security-tracker.debian.org/tracker/CVE-2026-78132  
                    strongswan | CVE-2026-78126   | https://security-tracker.debian.org/tracker/CVE-2026-78126  
                    strongswan | CVE-2026-78131   | https://security-tracker.debian.org/tracker/CVE-2026-78131  
                    strongswan | CVE-2026-78133   | https://security-tracker.debian.org/tracker/CVE-2026-78133  
                    strongswan | CVE-2026-78123   | https://security-tracker.debian.org/tracker/CVE-2026-78123  
                    strongswan | CVE-2026-78135   | https://security-tracker.debian.org/tracker/CVE-2026-78135  
                    strongswan | CVE-2026-78134   | https://security-tracker.debian.org/tracker/CVE-2026-78134  
                    strongswan | CVE-2026-78124   | https://security-tracker.debian.org/tracker/CVE-2026-78124  
                    strongswan | CVE-2026-78127   | https://security-tracker.debian.org/tracker/CVE-2026-78127  
                    strongswan | CVE-2026-78130   | https://security-tracker.debian.org/tracker/CVE-2026-78130  
                    strongswan | CVE-2026-78129   | https://security-tracker.debian.org/tracker/CVE-2026-78129  
                     syslog-ng | CVE-2022-38725   | https://security-tracker.debian.org/tracker/CVE-2022-38725  
                           tar | CVE-2026-18508   | https://security-tracker.debian.org/tracker/CVE-2026-18508  
                           tar | CVE-2026-18477   | https://security-tracker.debian.org/tracker/CVE-2026-18477  
                   timescaledb | CVE-2026-70633   | https://security-tracker.debian.org/tracker/CVE-2026-70633  
                   timescaledb | CVE-2026-70635   | https://security-tracker.debian.org/tracker/CVE-2026-70635  
                   timescaledb | CVE-2026-70634   | https://security-tracker.debian.org/tracker/CVE-2026-70634  
                     tinyproxy | CVE-2026-31842   | https://security-tracker.debian.org/tracker/CVE-2026-31842  
                           tor | CVE-2017-16541   | https://security-tracker.debian.org/tracker/CVE-2017-16541  
                           upx | CVE-2023-23456   | https://security-tracker.debian.org/tracker/CVE-2023-23456  
                           upx | CVE-2023-23457   | https://security-tracker.debian.org/tracker/CVE-2023-23457  
                           upx | CVE-2024-3209    | https://security-tracker.debian.org/tracker/CVE-2024-3209   
                           upx | CVE-2025-2849    | https://security-tracker.debian.org/tracker/CVE-2025-2849   
                    util-linux | CVE-2026-13595   | https://security-tracker.debian.org/tracker/CVE-2026-13595  
               util-linux-libs | CVE-2026-13595   | https://security-tracker.debian.org/tracker/CVE-2026-13595  
                          wget | CVE-2026-58472   | https://security-tracker.debian.org/tracker/CVE-2026-58472  
                           xen | CVE-2014-3672    | https://security-tracker.debian.org/tracker/CVE-2014-3672   
                           xen | CVE-2015-7504    | https://security-tracker.debian.org/tracker/CVE-2015-7504   
                           xen | CVE-2016-9383    | https://security-tracker.debian.org/tracker/CVE-2016-9383   
                           xen | CVE-2016-9380    | https://security-tracker.debian.org/tracker/CVE-2016-9380   
                           xen | CVE-2016-9386    | https://security-tracker.debian.org/tracker/CVE-2016-9386   
                           xen | CVE-2016-9379    | https://security-tracker.debian.org/tracker/CVE-2016-9379   
                           xen | CVE-2017-12134   | https://security-tracker.debian.org/tracker/CVE-2017-12134  
                           xen | CVE-2017-12137   | https://security-tracker.debian.org/tracker/CVE-2017-12137  
                           xen | CVE-2017-12135   | https://security-tracker.debian.org/tracker/CVE-2017-12135  
                           xen | CVE-2018-5244    | https://security-tracker.debian.org/tracker/CVE-2018-5244   
                           xen | CVE-2021-28696   | https://security-tracker.debian.org/tracker/CVE-2021-28696  
                           xen | CVE-2021-28695   | https://security-tracker.debian.org/tracker/CVE-2021-28695  
                           xen | CVE-2021-28698   | https://security-tracker.debian.org/tracker/CVE-2021-28698  
                           xen | CVE-2021-28699   | https://security-tracker.debian.org/tracker/CVE-2021-28699  
                           xen | CVE-2021-28694   | https://security-tracker.debian.org/tracker/CVE-2021-28694  
                           xen | CVE-2021-28692   | https://security-tracker.debian.org/tracker/CVE-2021-28692  
                           xen | CVE-2021-28700   | https://security-tracker.debian.org/tracker/CVE-2021-28700  
                           xen | CVE-2021-28701   | https://security-tracker.debian.org/tracker/CVE-2021-28701  
                           xen | CVE-2021-28703   | https://security-tracker.debian.org/tracker/CVE-2021-28703  
                           xen | CVE-2021-26313   | https://security-tracker.debian.org/tracker/CVE-2021-26313  
                           xen | CVE-2021-26314   | https://security-tracker.debian.org/tracker/CVE-2021-26314  
                           xen | CVE-2022-26363   | https://security-tracker.debian.org/tracker/CVE-2022-26363  
                           xen | CVE-2022-26364   | https://security-tracker.debian.org/tracker/CVE-2022-26364  
                           xen | CVE-2022-26362   | https://security-tracker.debian.org/tracker/CVE-2022-26362  
                           xen | CVE-2022-23033   | https://security-tracker.debian.org/tracker/CVE-2022-23033  
                           xen | CVE-2022-23035   | https://security-tracker.debian.org/tracker/CVE-2022-23035  
                           xen | CVE-2022-21125   | https://security-tracker.debian.org/tracker/CVE-2022-21125  
                           xen | CVE-2022-21166   | https://security-tracker.debian.org/tracker/CVE-2022-21166  
                           xen | CVE-2022-21123   | https://security-tracker.debian.org/tracker/CVE-2022-21123  
                           xen | CVE-2022-21127   | https://security-tracker.debian.org/tracker/CVE-2022-21127  
                           xen | CVE-2022-42332   | https://security-tracker.debian.org/tracker/CVE-2022-42332  
                           xen | CVE-2022-42324   | https://security-tracker.debian.org/tracker/CVE-2022-42324  
                           xen | CVE-2022-42319   | https://security-tracker.debian.org/tracker/CVE-2022-42319  
                           xen | CVE-2022-42325   | https://security-tracker.debian.org/tracker/CVE-2022-42325  
                           xen | CVE-2022-42326   | https://security-tracker.debian.org/tracker/CVE-2022-42326  
                           xen | CVE-2022-33747   | https://security-tracker.debian.org/tracker/CVE-2022-33747  
                           xen | CVE-2022-33745   | https://security-tracker.debian.org/tracker/CVE-2022-33745  
                           xen | CVE-2022-33748   | https://security-tracker.debian.org/tracker/CVE-2022-33748  
                           xen | CVE-2023-46839   | https://security-tracker.debian.org/tracker/CVE-2023-46839  
                           xen | CVE-2023-46842   | https://security-tracker.debian.org/tracker/CVE-2023-46842  
                           xen | CVE-2023-46836   | https://security-tracker.debian.org/tracker/CVE-2023-46836  
                           xen | CVE-2023-46840   | https://security-tracker.debian.org/tracker/CVE-2023-46840  
                           xen | CVE-2023-46841   | https://security-tracker.debian.org/tracker/CVE-2023-46841  
                           xen | CVE-2023-46835   | https://security-tracker.debian.org/tracker/CVE-2023-46835  
                           xen | CVE-2023-34325   | https://security-tracker.debian.org/tracker/CVE-2023-34325  
                           xen | CVE-2023-34320   | https://security-tracker.debian.org/tracker/CVE-2023-34320  
                           xen | CVE-2023-34319   | https://security-tracker.debian.org/tracker/CVE-2023-34319  
                           xen | CVE-2023-34326   | https://security-tracker.debian.org/tracker/CVE-2023-34326  
                           xen | CVE-2023-34327   | https://security-tracker.debian.org/tracker/CVE-2023-34327  
                           xen | CVE-2024-31143   | https://security-tracker.debian.org/tracker/CVE-2024-31143  
                           xen | CVE-2024-31145   | https://security-tracker.debian.org/tracker/CVE-2024-31145  
                           xen | CVE-2024-45817   | https://security-tracker.debian.org/tracker/CVE-2024-45817  
                           xen | CVE-2024-45819   | https://security-tracker.debian.org/tracker/CVE-2024-45819  
                           xen | CVE-2025-27465   | https://security-tracker.debian.org/tracker/CVE-2025-27465  
                           xen | CVE-2025-58147   | https://security-tracker.debian.org/tracker/CVE-2025-58147  
                           xen | CVE-2025-58148   | https://security-tracker.debian.org/tracker/CVE-2025-58148  
                           xen | CVE-2025-58149   | https://security-tracker.debian.org/tracker/CVE-2025-58149  
                           xen | CVE-2025-1713    | https://security-tracker.debian.org/tracker/CVE-2025-1713   
                           xen | CVE-2026-23555   | https://security-tracker.debian.org/tracker/CVE-2026-23555  
                           xen | CVE-2026-23554   | https://security-tracker.debian.org/tracker/CVE-2026-23554  
                           xen | CVE-2026-23558   | https://security-tracker.debian.org/tracker/CVE-2026-23558  
                           xen | CVE-2026-23553   | https://security-tracker.debian.org/tracker/CVE-2026-23553  
                           xen | CVE-2026-23557   | https://security-tracker.debian.org/tracker/CVE-2026-23557  
           xserver_xorg-server | CVE-2023-5574    | https://security-tracker.debian.org/tracker/CVE-2023-5574   
           xserver_xorg-server | CVE-2026-56000   | https://security-tracker.debian.org/tracker/CVE-2026-56000  
           xserver_xorg-server | CVE-2026-55999   | https://security-tracker.debian.org/tracker/CVE-2026-55999  
                          yajl | CVE-2023-33460   | https://security-tracker.debian.org/tracker/CVE-2023-33460  
                          yasm | CVE-2021-33464   | https://security-tracker.debian.org/tracker/CVE-2021-33464  
                          yasm | CVE-2021-33467   | https://security-tracker.debian.org/tracker/CVE-2021-33467  
                          yasm | CVE-2021-33455   | https://security-tracker.debian.org/tracker/CVE-2021-33455  
                          yasm | CVE-2021-33458   | https://security-tracker.debian.org/tracker/CVE-2021-33458  
                          yasm | CVE-2021-33461   | https://security-tracker.debian.org/tracker/CVE-2021-33461  
                          yasm | CVE-2021-33457   | https://security-tracker.debian.org/tracker/CVE-2021-33457  
                          yasm | CVE-2021-33465   | https://security-tracker.debian.org/tracker/CVE-2021-33465  
                          yasm | CVE-2021-33460   | https://security-tracker.debian.org/tracker/CVE-2021-33460  
                          yasm | CVE-2021-33462   | https://security-tracker.debian.org/tracker/CVE-2021-33462  
                          yasm | CVE-2021-33463   | https://security-tracker.debian.org/tracker/CVE-2021-33463  
                          yasm | CVE-2021-33466   | https://security-tracker.debian.org/tracker/CVE-2021-33466  
                          yasm | CVE-2021-33468   | https://security-tracker.debian.org/tracker/CVE-2021-33468  
                          yasm | CVE-2021-33456   | https://security-tracker.debian.org/tracker/CVE-2021-33456  
                          yasm | CVE-2021-33459   | https://security-tracker.debian.org/tracker/CVE-2021-33459  
                          yasm | CVE-2023-51258   | https://security-tracker.debian.org/tracker/CVE-2023-51258  
                          yasm | CVE-2023-31973   | https://security-tracker.debian.org/tracker/CVE-2023-31973  
                          yasm | CVE-2023-31974   | https://security-tracker.debian.org/tracker/CVE-2023-31974  
                          yasm | CVE-2023-31972   | https://security-tracker.debian.org/tracker/CVE-2023-31972  

CVEs for the '2026.08.x' branch
-------------------------------

             name              |       CVE        |                             link                            
-------------------------------+------------------+--------------------------------------------------------------
                         argus | CVE-2011-3332    | https://security-tracker.debian.org/tracker/CVE-2011-3332   
                         asn1c | CVE-2017-12966   | https://security-tracker.debian.org/tracker/CVE-2017-12966  
                         asn1c | CVE-2020-23911   | https://security-tracker.debian.org/tracker/CVE-2020-23911  
                         asn1c | CVE-2020-23910   | https://security-tracker.debian.org/tracker/CVE-2020-23910  
                         avahi | CVE-2025-59529   | https://security-tracker.debian.org/tracker/CVE-2025-59529  
                    berkeleydb | CVE-2017-3610    | https://security-tracker.debian.org/tracker/CVE-2017-3610   
                    berkeleydb | CVE-2017-3616    | https://security-tracker.debian.org/tracker/CVE-2017-3616   
                    berkeleydb | CVE-2017-3608    | https://security-tracker.debian.org/tracker/CVE-2017-3608   
                    berkeleydb | CVE-2017-3604    | https://security-tracker.debian.org/tracker/CVE-2017-3604   
                    berkeleydb | CVE-2017-3614    | https://security-tracker.debian.org/tracker/CVE-2017-3614   
                    berkeleydb | CVE-2017-3617    | https://security-tracker.debian.org/tracker/CVE-2017-3617   
                    berkeleydb | CVE-2017-3606    | https://security-tracker.debian.org/tracker/CVE-2017-3606   
                    berkeleydb | CVE-2017-3607    | https://security-tracker.debian.org/tracker/CVE-2017-3607   
                    berkeleydb | CVE-2017-3609    | https://security-tracker.debian.org/tracker/CVE-2017-3609   
                    berkeleydb | CVE-2017-3611    | https://security-tracker.debian.org/tracker/CVE-2017-3611   
                    berkeleydb | CVE-2017-3613    | https://security-tracker.debian.org/tracker/CVE-2017-3613   
                    berkeleydb | CVE-2017-3605    | https://security-tracker.debian.org/tracker/CVE-2017-3605   
                    berkeleydb | CVE-2017-3612    | https://security-tracker.debian.org/tracker/CVE-2017-3612   
                    berkeleydb | CVE-2017-3615    | https://security-tracker.debian.org/tracker/CVE-2017-3615   
                    berkeleydb | CVE-2019-2708    | https://security-tracker.debian.org/tracker/CVE-2019-2708   
                    berkeleydb | CVE-2020-2981    | https://security-tracker.debian.org/tracker/CVE-2020-2981   
                      binutils | CVE-2025-69649   | https://security-tracker.debian.org/tracker/CVE-2025-69649  
                      binutils | CVE-2025-69647   | https://security-tracker.debian.org/tracker/CVE-2025-69647  
                      binutils | CVE-2025-69648   | https://security-tracker.debian.org/tracker/CVE-2025-69648  
                      binutils | CVE-2025-69651   | https://security-tracker.debian.org/tracker/CVE-2025-69651  
                      binutils | CVE-2025-69652   | https://security-tracker.debian.org/tracker/CVE-2025-69652  
                      binutils | CVE-2025-69650   | https://security-tracker.debian.org/tracker/CVE-2025-69650  
                      binutils | CVE-2025-69644   | https://security-tracker.debian.org/tracker/CVE-2025-69644  
                      binutils | CVE-2026-6846    | https://security-tracker.debian.org/tracker/CVE-2026-6846   
           binutils-bare-metal | CVE-2026-90828   | https://security-tracker.debian.org/tracker/CVE-2026-90828  
           binutils-bare-metal | CVE-2026-90803   | https://security-tracker.debian.org/tracker/CVE-2026-90803  
           binutils-bare-metal | CVE-2026-90804   | https://security-tracker.debian.org/tracker/CVE-2026-90804  
           binutils-bare-metal | CVE-2026-90829   | https://security-tracker.debian.org/tracker/CVE-2026-90829  
           binutils-bare-metal | CVE-2026-90801   | https://security-tracker.debian.org/tracker/CVE-2026-90801  
           binutils-bare-metal | CVE-2026-90802   | https://security-tracker.debian.org/tracker/CVE-2026-90802  
           binutils-bare-metal | CVE-2026-90830   | https://security-tracker.debian.org/tracker/CVE-2026-90830  
           binutils-bare-metal | CVE-2026-90831   | https://security-tracker.debian.org/tracker/CVE-2026-90831  
           binutils-bare-metal | CVE-2026-91782   | https://security-tracker.debian.org/tracker/CVE-2026-91782  
           binutils-bare-metal | CVE-2026-91781   | https://security-tracker.debian.org/tracker/CVE-2026-91781  
           binutils-bare-metal | CVE-2026-91779   | https://security-tracker.debian.org/tracker/CVE-2026-91779  
           binutils-bare-metal | CVE-2026-91780   | https://security-tracker.debian.org/tracker/CVE-2026-91780  
                         bison | CVE-2026-56390   | https://security-tracker.debian.org/tracker/CVE-2026-56390  
                         bison | CVE-2026-56389   | https://security-tracker.debian.org/tracker/CVE-2026-56389  
                       bitcoin | CVE-2012-4682    | https://security-tracker.debian.org/tracker/CVE-2012-4682   
                       bitcoin | CVE-2012-4683    | https://security-tracker.debian.org/tracker/CVE-2012-4683   
                       bitcoin | CVE-2012-1909    | https://security-tracker.debian.org/tracker/CVE-2012-1909   
                       bitcoin | CVE-2013-2293    | https://security-tracker.debian.org/tracker/CVE-2013-2293   
                       bitcoin | CVE-2013-2272    | https://security-tracker.debian.org/tracker/CVE-2013-2272   
                       bitcoin | CVE-2013-2273    | https://security-tracker.debian.org/tracker/CVE-2013-2273   
                       bitcoin | CVE-2013-2292    | https://security-tracker.debian.org/tracker/CVE-2013-2292   
                       bitcoin | CVE-2013-3220    | https://security-tracker.debian.org/tracker/CVE-2013-3220   
                         botan | CVE-2026-44378   | https://security-tracker.debian.org/tracker/CVE-2026-44378  
                       busybox | CVE-2026-38755   | https://security-tracker.debian.org/tracker/CVE-2026-38755  
                       busybox | CVE-2026-38754   | https://security-tracker.debian.org/tracker/CVE-2026-38754  
                       busybox | CVE-2026-38753   | https://security-tracker.debian.org/tracker/CVE-2026-38753  
                        bwm-ng | CVE-2023-26129   | https://security-tracker.debian.org/tracker/CVE-2023-26129  
                      civetweb | CVE-2026-5789    | https://security-tracker.debian.org/tracker/CVE-2026-5789   
                         cjson | CVE-2026-67216   | https://security-tracker.debian.org/tracker/CVE-2026-67216  
                         cjson | CVE-2026-67217   | https://security-tracker.debian.org/tracker/CVE-2026-67217  
                         cjson | CVE-2026-67215   | https://security-tracker.debian.org/tracker/CVE-2026-67215  
                         cjson | CVE-2026-16554   | https://security-tracker.debian.org/tracker/CVE-2026-16554  
                     coreutils | CVE-2016-2781    | https://security-tracker.debian.org/tracker/CVE-2016-2781   
                     coreutils | CVE-2026-56391   | https://security-tracker.debian.org/tracker/CVE-2026-56391  
                          cpio | CVE-2010-4226    | https://security-tracker.debian.org/tracker/CVE-2010-4226   
                          crun | CVE-2026-30892   | https://security-tracker.debian.org/tracker/CVE-2026-30892  
               cryptodev-linux | CVE-2026-28529   | https://security-tracker.debian.org/tracker/CVE-2026-28529  
                      cryptopp | CVE-2023-50981   | https://security-tracker.debian.org/tracker/CVE-2023-50981  
                      cryptopp | CVE-2023-50979   | https://security-tracker.debian.org/tracker/CVE-2023-50979  
                      cryptopp | CVE-2023-50980   | https://security-tracker.debian.org/tracker/CVE-2023-50980  
                          cups | CVE-2026-107885  | https://security-tracker.debian.org/tracker/CVE-2026-107885 
                        dhcpcd | CVE-2026-56113   | https://security-tracker.debian.org/tracker/CVE-2026-56113  
                        dhcpcd | CVE-2026-56114   | https://security-tracker.debian.org/tracker/CVE-2026-56114  
                        dhcpcd | CVE-2026-56116   | https://security-tracker.debian.org/tracker/CVE-2026-56116  
                        dhcpcd | CVE-2026-56117   | https://security-tracker.debian.org/tracker/CVE-2026-56117  
                        docker | CVE-2014-0048    | https://security-tracker.debian.org/tracker/CVE-2014-0048   
                        docker | CVE-2014-8179    | https://security-tracker.debian.org/tracker/CVE-2014-8179   
                        docker | CVE-2014-8178    | https://security-tracker.debian.org/tracker/CVE-2014-8178   
                        docker | CVE-2015-3627    | https://security-tracker.debian.org/tracker/CVE-2015-3627   
                        docker | CVE-2015-3630    | https://security-tracker.debian.org/tracker/CVE-2015-3630   
                        docker | CVE-2015-3631    | https://security-tracker.debian.org/tracker/CVE-2015-3631   
                        docker | CVE-2015-1843    | https://security-tracker.debian.org/tracker/CVE-2015-1843   
                        docker | CVE-2016-3697    | https://security-tracker.debian.org/tracker/CVE-2016-3697   
                        docker | CVE-2017-14992   | https://security-tracker.debian.org/tracker/CVE-2017-14992  
                        docker | CVE-2019-13509   | https://security-tracker.debian.org/tracker/CVE-2019-13509  
                        docker | CVE-2019-15752   | https://security-tracker.debian.org/tracker/CVE-2019-15752  
                        docker | CVE-2019-5736    | https://security-tracker.debian.org/tracker/CVE-2019-5736   
                        docker | CVE-2019-16884   | https://security-tracker.debian.org/tracker/CVE-2019-16884  
                        docker | CVE-2019-13139   | https://security-tracker.debian.org/tracker/CVE-2019-13139  
                        docker | CVE-2020-27534   | https://security-tracker.debian.org/tracker/CVE-2020-27534  
                        docker | CVE-2021-33183   | https://security-tracker.debian.org/tracker/CVE-2021-33183  
                        docker | CVE-2021-21284   | https://security-tracker.debian.org/tracker/CVE-2021-21284  
                        docker | CVE-2021-21285   | https://security-tracker.debian.org/tracker/CVE-2021-21285  
                        docker | CVE-2021-3162    | https://security-tracker.debian.org/tracker/CVE-2021-3162   
                        docker | CVE-2022-25365   | https://security-tracker.debian.org/tracker/CVE-2022-25365  
                 docker-engine | CVE-2026-41568   | https://security-tracker.debian.org/tracker/CVE-2026-41568  
                 docker-engine | CVE-2026-42306   | https://security-tracker.debian.org/tracker/CVE-2026-42306  
                      domoticz | CVE-2026-1001    | https://security-tracker.debian.org/tracker/CVE-2026-1001   
                       dovecot | CVE-2025-59032   | https://security-tracker.debian.org/tracker/CVE-2025-59032  
                       dovecot | CVE-2025-59028   | https://security-tracker.debian.org/tracker/CVE-2025-59028  
                       dovecot | CVE-2025-59031   | https://security-tracker.debian.org/tracker/CVE-2025-59031  
                       dovecot | CVE-2026-33603   | https://security-tracker.debian.org/tracker/CVE-2026-33603  
                       dovecot | CVE-2026-0394    | https://security-tracker.debian.org/tracker/CVE-2026-0394   
                       dovecot | CVE-2026-40016   | https://security-tracker.debian.org/tracker/CVE-2026-40016  
                       dovecot | CVE-2026-40020   | https://security-tracker.debian.org/tracker/CVE-2026-40020  
                       dovecot | CVE-2026-42006   | https://security-tracker.debian.org/tracker/CVE-2026-42006  
                       dovecot | CVE-2026-24031   | https://security-tracker.debian.org/tracker/CVE-2026-24031  
                       dovecot | CVE-2026-27857   | https://security-tracker.debian.org/tracker/CVE-2026-27857  
                       dovecot | CVE-2026-27855   | https://security-tracker.debian.org/tracker/CVE-2026-27855  
                       dovecot | CVE-2026-27858   | https://security-tracker.debian.org/tracker/CVE-2026-27858  
                       dovecot | CVE-2026-27856   | https://security-tracker.debian.org/tracker/CVE-2026-27856  
                       dovecot | CVE-2026-27860   | https://security-tracker.debian.org/tracker/CVE-2026-27860  
                       dovecot | CVE-2026-27851   | https://security-tracker.debian.org/tracker/CVE-2026-27851  
                       dovecot | CVE-2026-27859   | https://security-tracker.debian.org/tracker/CVE-2026-27859  
                      easy-rsa | CVE-2024-13454   | https://security-tracker.debian.org/tracker/CVE-2024-13454  
                          edk2 | CVE-2014-8271    | https://security-tracker.debian.org/tracker/CVE-2014-8271   
                         emlog | CVE-2021-44584   | https://security-tracker.debian.org/tracker/CVE-2021-44584  
                         emlog | CVE-2022-1526    | https://security-tracker.debian.org/tracker/CVE-2022-1526   
                         emlog | CVE-2022-3968    | https://security-tracker.debian.org/tracker/CVE-2022-3968   
                         emlog | CVE-2023-43291   | https://security-tracker.debian.org/tracker/CVE-2023-43291  
                         emlog | CVE-2024-12842   | https://security-tracker.debian.org/tracker/CVE-2024-12842  
                         emlog | CVE-2024-12846   | https://security-tracker.debian.org/tracker/CVE-2024-12846  
                         emlog | CVE-2024-12843   | https://security-tracker.debian.org/tracker/CVE-2024-12843  
                         emlog | CVE-2024-12841   | https://security-tracker.debian.org/tracker/CVE-2024-12841  
                         emlog | CVE-2024-12845   | https://security-tracker.debian.org/tracker/CVE-2024-12845  
                         emlog | CVE-2024-12844   | https://security-tracker.debian.org/tracker/CVE-2024-12844  
                         emlog | CVE-2024-46540   | https://security-tracker.debian.org/tracker/CVE-2024-46540  
                         emlog | CVE-2024-50655   | https://security-tracker.debian.org/tracker/CVE-2024-50655  
                         emlog | CVE-2025-53926   | https://security-tracker.debian.org/tracker/CVE-2025-53926  
                         emlog | CVE-2025-53923   | https://security-tracker.debian.org/tracker/CVE-2025-53923  
                         emlog | CVE-2025-53924   | https://security-tracker.debian.org/tracker/CVE-2025-53924  
                         emlog | CVE-2025-53925   | https://security-tracker.debian.org/tracker/CVE-2025-53925  
                         emlog | CVE-2025-61930   | https://security-tracker.debian.org/tracker/CVE-2025-61930  
                         emlog | CVE-2025-61769   | https://security-tracker.debian.org/tracker/CVE-2025-61769  
                         emlog | CVE-2025-47787   | https://security-tracker.debian.org/tracker/CVE-2025-47787  
                         emlog | CVE-2025-47785   | https://security-tracker.debian.org/tracker/CVE-2025-47785  
                         emlog | CVE-2025-47784   | https://security-tracker.debian.org/tracker/CVE-2025-47784  
                         emlog | CVE-2025-61597   | https://security-tracker.debian.org/tracker/CVE-2025-61597  
                         emlog | CVE-2025-61599   | https://security-tracker.debian.org/tracker/CVE-2025-61599  
                         emlog | CVE-2025-30372   | https://security-tracker.debian.org/tracker/CVE-2025-30372  
                         emlog | CVE-2025-9296    | https://security-tracker.debian.org/tracker/CVE-2025-9296   
                         emlog | CVE-2025-5886    | https://security-tracker.debian.org/tracker/CVE-2025-5886   
                         emlog | CVE-2026-22799   | https://security-tracker.debian.org/tracker/CVE-2026-22799  
                         emlog | CVE-2026-34229   | https://security-tracker.debian.org/tracker/CVE-2026-34229  
                         emlog | CVE-2026-34228   | https://security-tracker.debian.org/tracker/CVE-2026-34228  
                         emlog | CVE-2026-34607   | https://security-tracker.debian.org/tracker/CVE-2026-34607  
                         emlog | CVE-2026-21433   | https://security-tracker.debian.org/tracker/CVE-2026-21433  
                         emlog | CVE-2026-31954   | https://security-tracker.debian.org/tracker/CVE-2026-31954  
                         emlog | CVE-2026-34788   | https://security-tracker.debian.org/tracker/CVE-2026-34788  
                         emlog | CVE-2026-34787   | https://security-tracker.debian.org/tracker/CVE-2026-34787  
                        erlang | CVE-2026-48860   | https://security-tracker.debian.org/tracker/CVE-2026-48860  
                        erlang | CVE-2026-48856   | https://security-tracker.debian.org/tracker/CVE-2026-48856  
                        erlang | CVE-2026-48858   | https://security-tracker.debian.org/tracker/CVE-2026-48858  
                        erlang | CVE-2026-48855   | https://security-tracker.debian.org/tracker/CVE-2026-48855  
                        erlang | CVE-2026-42792   | https://security-tracker.debian.org/tracker/CVE-2026-42792  
                        erlang | CVE-2026-53422   | https://security-tracker.debian.org/tracker/CVE-2026-53422  
                        erlang | CVE-2026-55952   | https://security-tracker.debian.org/tracker/CVE-2026-55952  
                        erlang | CVE-2026-55950   | https://security-tracker.debian.org/tracker/CVE-2026-55950  
                        erlang | CVE-2026-55953   | https://security-tracker.debian.org/tracker/CVE-2026-55953  
                        erlang | CVE-2026-49760   | https://security-tracker.debian.org/tracker/CVE-2026-49760  
                        erlang | CVE-2026-49759   | https://security-tracker.debian.org/tracker/CVE-2026-49759  
                        erlang | CVE-2026-58227   | https://security-tracker.debian.org/tracker/CVE-2026-58227  
                        erlang | CVE-2026-55737   | https://security-tracker.debian.org/tracker/CVE-2026-55737  
                        erlang | CVE-2026-54887   | https://security-tracker.debian.org/tracker/CVE-2026-54887  
                        erlang | CVE-2026-54886   | https://security-tracker.debian.org/tracker/CVE-2026-54886  
                        erlang | CVE-2026-54891   | https://security-tracker.debian.org/tracker/CVE-2026-54891  
                        erlang | CVE-2026-59251   | https://security-tracker.debian.org/tracker/CVE-2026-59251  
                        ffmpeg | CVE-2023-50007   | https://security-tracker.debian.org/tracker/CVE-2023-50007  
                        ffmpeg | CVE-2023-50008   | https://security-tracker.debian.org/tracker/CVE-2023-50008  
                        ffmpeg | CVE-2023-50009   | https://security-tracker.debian.org/tracker/CVE-2023-50009  
                        ffmpeg | CVE-2023-50010   | https://security-tracker.debian.org/tracker/CVE-2023-50010  
                        ffmpeg | CVE-2023-49502   | https://security-tracker.debian.org/tracker/CVE-2023-49502  
                        ffmpeg | CVE-2024-31585   | https://security-tracker.debian.org/tracker/CVE-2024-31585  
                        ffmpeg | CVE-2024-31582   | https://security-tracker.debian.org/tracker/CVE-2024-31582  
                        ffmpeg | CVE-2024-31578   | https://security-tracker.debian.org/tracker/CVE-2024-31578  
                        ffmpeg | CVE-2025-12343   | https://security-tracker.debian.org/tracker/CVE-2025-12343  
                        ffmpeg | CVE-2025-1373    | https://security-tracker.debian.org/tracker/CVE-2025-1373   
                        ffmpeg | CVE-2025-10256   | https://security-tracker.debian.org/tracker/CVE-2025-10256  
                        ffmpeg | CVE-2025-1594    | https://security-tracker.debian.org/tracker/CVE-2025-1594   
                        ffmpeg | CVE-2025-25469   | https://security-tracker.debian.org/tracker/CVE-2025-25469  
                        ffmpeg | CVE-2025-25468   | https://security-tracker.debian.org/tracker/CVE-2025-25468  
                        ffmpeg | CVE-2026-64834   | https://security-tracker.debian.org/tracker/CVE-2026-64834  
                        ffmpeg | CVE-2026-64835   | https://security-tracker.debian.org/tracker/CVE-2026-64835  
                        ffmpeg | CVE-2026-64832   | https://security-tracker.debian.org/tracker/CVE-2026-64832  
                        ffmpeg | CVE-2026-64833   | https://security-tracker.debian.org/tracker/CVE-2026-64833  
                        ffmpeg | CVE-2026-64830   | https://security-tracker.debian.org/tracker/CVE-2026-64830  
                        ffmpeg | CVE-2026-30754   | https://security-tracker.debian.org/tracker/CVE-2026-30754  
                        ffmpeg | CVE-2026-96611   | https://security-tracker.debian.org/tracker/CVE-2026-96611  
                        ffmpeg | CVE-2026-137907  | https://security-tracker.debian.org/tracker/CVE-2026-137907 
                        ffmpeg | CVE-2026-137906  | https://security-tracker.debian.org/tracker/CVE-2026-137906 
                        ffmpeg | CVE-2026-137905  | https://security-tracker.debian.org/tracker/CVE-2026-137905 
                        ffmpeg | CVE-2026-137911  | https://security-tracker.debian.org/tracker/CVE-2026-137911 
                        ffmpeg | CVE-2026-137910  | https://security-tracker.debian.org/tracker/CVE-2026-137910 
                        ffmpeg | CVE-2026-137909  | https://security-tracker.debian.org/tracker/CVE-2026-137909 
                        ffmpeg | CVE-2026-65706   | https://security-tracker.debian.org/tracker/CVE-2026-65706  
                        ffmpeg | CVE-2026-65704   | https://security-tracker.debian.org/tracker/CVE-2026-65704  
                        ffmpeg | CVE-2026-65703   | https://security-tracker.debian.org/tracker/CVE-2026-65703  
                        ffmpeg | CVE-2026-65705   | https://security-tracker.debian.org/tracker/CVE-2026-65705  
                        ffmpeg | CVE-2026-52297   | https://security-tracker.debian.org/tracker/CVE-2026-52297  
                        ffmpeg | CVE-2026-52296   | https://security-tracker.debian.org/tracker/CVE-2026-52296  
                        ffmpeg | CVE-2026-52295   | https://security-tracker.debian.org/tracker/CVE-2026-52295  
                        ffmpeg | CVE-2026-66037   | https://security-tracker.debian.org/tracker/CVE-2026-66037  
                        ffmpeg | CVE-2026-66039   | https://security-tracker.debian.org/tracker/CVE-2026-66039  
                        ffmpeg | CVE-2026-66040   | https://security-tracker.debian.org/tracker/CVE-2026-66040  
                        ffmpeg | CVE-2026-66036   | https://security-tracker.debian.org/tracker/CVE-2026-66036  
                        ffmpeg | CVE-2026-66038   | https://security-tracker.debian.org/tracker/CVE-2026-66038  
                        ffmpeg | CVE-2026-40962   | https://security-tracker.debian.org/tracker/CVE-2026-40962  
                        ffmpeg | CVE-2026-125203  | https://security-tracker.debian.org/tracker/CVE-2026-125203 
                        ffmpeg | CVE-2026-125226  | https://security-tracker.debian.org/tracker/CVE-2026-125226 
                        ffmpeg | CVE-2026-125227  | https://security-tracker.debian.org/tracker/CVE-2026-125227 
                        ffmpeg | CVE-2026-125201  | https://security-tracker.debian.org/tracker/CVE-2026-125201 
                        ffmpeg | CVE-2026-125257  | https://security-tracker.debian.org/tracker/CVE-2026-125257 
                        ffmpeg | CVE-2026-125206  | https://security-tracker.debian.org/tracker/CVE-2026-125206 
                        ffmpeg | CVE-2026-125216  | https://security-tracker.debian.org/tracker/CVE-2026-125216 
                        ffmpeg | CVE-2026-125261  | https://security-tracker.debian.org/tracker/CVE-2026-125261 
                        ffmpeg | CVE-2026-125209  | https://security-tracker.debian.org/tracker/CVE-2026-125209 
                        ffmpeg | CVE-2026-125250  | https://security-tracker.debian.org/tracker/CVE-2026-125250 
                        ffmpeg | CVE-2026-125242  | https://security-tracker.debian.org/tracker/CVE-2026-125242 
                        ffmpeg | CVE-2026-125204  | https://security-tracker.debian.org/tracker/CVE-2026-125204 
                        ffmpeg | CVE-2026-125245  | https://security-tracker.debian.org/tracker/CVE-2026-125245 
                        ffmpeg | CVE-2026-125231  | https://security-tracker.debian.org/tracker/CVE-2026-125231 
                        ffmpeg | CVE-2026-125264  | https://security-tracker.debian.org/tracker/CVE-2026-125264 
                        ffmpeg | CVE-2026-125266  | https://security-tracker.debian.org/tracker/CVE-2026-125266 
                        ffmpeg | CVE-2026-125267  | https://security-tracker.debian.org/tracker/CVE-2026-125267 
                        ffmpeg | CVE-2026-125224  | https://security-tracker.debian.org/tracker/CVE-2026-125224 
                        ffmpeg | CVE-2026-125260  | https://security-tracker.debian.org/tracker/CVE-2026-125260 
                        ffmpeg | CVE-2026-125259  | https://security-tracker.debian.org/tracker/CVE-2026-125259 
                        ffmpeg | CVE-2026-125221  | https://security-tracker.debian.org/tracker/CVE-2026-125221 
                        ffmpeg | CVE-2026-125210  | https://security-tracker.debian.org/tracker/CVE-2026-125210 
                        ffmpeg | CVE-2026-125240  | https://security-tracker.debian.org/tracker/CVE-2026-125240 
                        ffmpeg | CVE-2026-125214  | https://security-tracker.debian.org/tracker/CVE-2026-125214 
                        ffmpeg | CVE-2026-125255  | https://security-tracker.debian.org/tracker/CVE-2026-125255 
                        ffmpeg | CVE-2026-125235  | https://security-tracker.debian.org/tracker/CVE-2026-125235 
                        ffmpeg | CVE-2026-125205  | https://security-tracker.debian.org/tracker/CVE-2026-125205 
                        ffmpeg | CVE-2026-125244  | https://security-tracker.debian.org/tracker/CVE-2026-125244 
                        ffmpeg | CVE-2026-125238  | https://security-tracker.debian.org/tracker/CVE-2026-125238 
                        ffmpeg | CVE-2026-125239  | https://security-tracker.debian.org/tracker/CVE-2026-125239 
                        ffmpeg | CVE-2026-125241  | https://security-tracker.debian.org/tracker/CVE-2026-125241 
                        ffmpeg | CVE-2026-125217  | https://security-tracker.debian.org/tracker/CVE-2026-125217 
                        ffmpeg | CVE-2026-125202  | https://security-tracker.debian.org/tracker/CVE-2026-125202 
                        ffmpeg | CVE-2026-125268  | https://security-tracker.debian.org/tracker/CVE-2026-125268 
                        ffmpeg | CVE-2026-125208  | https://security-tracker.debian.org/tracker/CVE-2026-125208 
                        ffmpeg | CVE-2026-125254  | https://security-tracker.debian.org/tracker/CVE-2026-125254 
                        ffmpeg | CVE-2026-125222  | https://security-tracker.debian.org/tracker/CVE-2026-125222 
                        ffmpeg | CVE-2026-125213  | https://security-tracker.debian.org/tracker/CVE-2026-125213 
                        ffmpeg | CVE-2026-125246  | https://security-tracker.debian.org/tracker/CVE-2026-125246 
                        ffmpeg | CVE-2026-125211  | https://security-tracker.debian.org/tracker/CVE-2026-125211 
                        ffmpeg | CVE-2026-125243  | https://security-tracker.debian.org/tracker/CVE-2026-125243 
                        ffmpeg | CVE-2026-125225  | https://security-tracker.debian.org/tracker/CVE-2026-125225 
                        ffmpeg | CVE-2026-125232  | https://security-tracker.debian.org/tracker/CVE-2026-125232 
                        ffmpeg | CVE-2026-125230  | https://security-tracker.debian.org/tracker/CVE-2026-125230 
                        ffmpeg | CVE-2026-125219  | https://security-tracker.debian.org/tracker/CVE-2026-125219 
                        ffmpeg | CVE-2026-125251  | https://security-tracker.debian.org/tracker/CVE-2026-125251 
                        ffmpeg | CVE-2026-125256  | https://security-tracker.debian.org/tracker/CVE-2026-125256 
                        ffmpeg | CVE-2026-125258  | https://security-tracker.debian.org/tracker/CVE-2026-125258 
                        ffmpeg | CVE-2026-125252  | https://security-tracker.debian.org/tracker/CVE-2026-125252 
                        ffmpeg | CVE-2026-125270  | https://security-tracker.debian.org/tracker/CVE-2026-125270 
                        ffmpeg | CVE-2026-125262  | https://security-tracker.debian.org/tracker/CVE-2026-125262 
                        ffmpeg | CVE-2026-125269  | https://security-tracker.debian.org/tracker/CVE-2026-125269 
                        ffmpeg | CVE-2026-125207  | https://security-tracker.debian.org/tracker/CVE-2026-125207 
                        ffmpeg | CVE-2026-125228  | https://security-tracker.debian.org/tracker/CVE-2026-125228 
                        ffmpeg | CVE-2026-125247  | https://security-tracker.debian.org/tracker/CVE-2026-125247 
                        ffmpeg | CVE-2026-125212  | https://security-tracker.debian.org/tracker/CVE-2026-125212 
                        ffmpeg | CVE-2026-125218  | https://security-tracker.debian.org/tracker/CVE-2026-125218 
                        ffmpeg | CVE-2026-125200  | https://security-tracker.debian.org/tracker/CVE-2026-125200 
                        ffmpeg | CVE-2026-125220  | https://security-tracker.debian.org/tracker/CVE-2026-125220 
                        ffmpeg | CVE-2026-125265  | https://security-tracker.debian.org/tracker/CVE-2026-125265 
                        ffmpeg | CVE-2026-125229  | https://security-tracker.debian.org/tracker/CVE-2026-125229 
                        ffmpeg | CVE-2026-125236  | https://security-tracker.debian.org/tracker/CVE-2026-125236 
                        ffmpeg | CVE-2026-125233  | https://security-tracker.debian.org/tracker/CVE-2026-125233 
                        ffmpeg | CVE-2026-125253  | https://security-tracker.debian.org/tracker/CVE-2026-125253 
                        ffmpeg | CVE-2026-125234  | https://security-tracker.debian.org/tracker/CVE-2026-125234 
                        ffmpeg | CVE-2026-135729  | https://security-tracker.debian.org/tracker/CVE-2026-135729 
                        ffmpeg | CVE-2026-135710  | https://security-tracker.debian.org/tracker/CVE-2026-135710 
                        ffmpeg | CVE-2026-135743  | https://security-tracker.debian.org/tracker/CVE-2026-135743 
                        ffmpeg | CVE-2026-135733  | https://security-tracker.debian.org/tracker/CVE-2026-135733 
                        ffmpeg | CVE-2026-135727  | https://security-tracker.debian.org/tracker/CVE-2026-135727 
                        ffmpeg | CVE-2026-135709  | https://security-tracker.debian.org/tracker/CVE-2026-135709 
                        ffmpeg | CVE-2026-135714  | https://security-tracker.debian.org/tracker/CVE-2026-135714 
                        ffmpeg | CVE-2026-135704  | https://security-tracker.debian.org/tracker/CVE-2026-135704 
                        ffmpeg | CVE-2026-135707  | https://security-tracker.debian.org/tracker/CVE-2026-135707 
                        ffmpeg | CVE-2026-135711  | https://security-tracker.debian.org/tracker/CVE-2026-135711 
                        ffmpeg | CVE-2026-135737  | https://security-tracker.debian.org/tracker/CVE-2026-135737 
                        ffmpeg | CVE-2026-135723  | https://security-tracker.debian.org/tracker/CVE-2026-135723 
                        ffmpeg | CVE-2026-135740  | https://security-tracker.debian.org/tracker/CVE-2026-135740 
                        ffmpeg | CVE-2026-135731  | https://security-tracker.debian.org/tracker/CVE-2026-135731 
                        ffmpeg | CVE-2026-135724  | https://security-tracker.debian.org/tracker/CVE-2026-135724 
                        ffmpeg | CVE-2026-135726  | https://security-tracker.debian.org/tracker/CVE-2026-135726 
                        ffmpeg | CVE-2026-135730  | https://security-tracker.debian.org/tracker/CVE-2026-135730 
                        ffmpeg | CVE-2026-135735  | https://security-tracker.debian.org/tracker/CVE-2026-135735 
                        ffmpeg | CVE-2026-135738  | https://security-tracker.debian.org/tracker/CVE-2026-135738 
                        ffmpeg | CVE-2026-135742  | https://security-tracker.debian.org/tracker/CVE-2026-135742 
                        ffmpeg | CVE-2026-135734  | https://security-tracker.debian.org/tracker/CVE-2026-135734 
                        ffmpeg | CVE-2026-135713  | https://security-tracker.debian.org/tracker/CVE-2026-135713 
                        ffmpeg | CVE-2026-135745  | https://security-tracker.debian.org/tracker/CVE-2026-135745 
                        ffmpeg | CVE-2026-135715  | https://security-tracker.debian.org/tracker/CVE-2026-135715 
                        ffmpeg | CVE-2026-135705  | https://security-tracker.debian.org/tracker/CVE-2026-135705 
                        ffmpeg | CVE-2026-135741  | https://security-tracker.debian.org/tracker/CVE-2026-135741 
                        ffmpeg | CVE-2026-135725  | https://security-tracker.debian.org/tracker/CVE-2026-135725 
                        ffmpeg | CVE-2026-135728  | https://security-tracker.debian.org/tracker/CVE-2026-135728 
                        ffmpeg | CVE-2026-135719  | https://security-tracker.debian.org/tracker/CVE-2026-135719 
                        ffmpeg | CVE-2026-135722  | https://security-tracker.debian.org/tracker/CVE-2026-135722 
                        ffmpeg | CVE-2026-135706  | https://security-tracker.debian.org/tracker/CVE-2026-135706 
                        ffmpeg | CVE-2026-135732  | https://security-tracker.debian.org/tracker/CVE-2026-135732 
                        ffmpeg | CVE-2026-135721  | https://security-tracker.debian.org/tracker/CVE-2026-135721 
                        ffmpeg | CVE-2026-135744  | https://security-tracker.debian.org/tracker/CVE-2026-135744 
                        ffmpeg | CVE-2026-135703  | https://security-tracker.debian.org/tracker/CVE-2026-135703 
                        ffmpeg | CVE-2026-135712  | https://security-tracker.debian.org/tracker/CVE-2026-135712 
                        ffmpeg | CVE-2026-135736  | https://security-tracker.debian.org/tracker/CVE-2026-135736 
                        ffmpeg | CVE-2026-135716  | https://security-tracker.debian.org/tracker/CVE-2026-135716 
                        ffmpeg | CVE-2026-107696  | https://security-tracker.debian.org/tracker/CVE-2026-107696 
                        ffmpeg | CVE-2026-107675  | https://security-tracker.debian.org/tracker/CVE-2026-107675 
                        ffmpeg | CVE-2026-107698  | https://security-tracker.debian.org/tracker/CVE-2026-107698 
                        ffmpeg | CVE-2026-107676  | https://security-tracker.debian.org/tracker/CVE-2026-107676 
                        ffmpeg | CVE-2026-107695  | https://security-tracker.debian.org/tracker/CVE-2026-107695 
                        ffmpeg | CVE-2026-107678  | https://security-tracker.debian.org/tracker/CVE-2026-107678 
                        ffmpeg | CVE-2026-107677  | https://security-tracker.debian.org/tracker/CVE-2026-107677 
                        ffmpeg | CVE-2026-107660  | https://security-tracker.debian.org/tracker/CVE-2026-107660 
                        ffmpeg | CVE-2026-107697  | https://security-tracker.debian.org/tracker/CVE-2026-107697 
                        ffmpeg | CVE-2026-70631   | https://security-tracker.debian.org/tracker/CVE-2026-70631  
                        ffmpeg | CVE-2026-70628   | https://security-tracker.debian.org/tracker/CVE-2026-70628  
                        ffmpeg | CVE-2026-70630   | https://security-tracker.debian.org/tracker/CVE-2026-70630  
                        ffmpeg | CVE-2026-70629   | https://security-tracker.debian.org/tracker/CVE-2026-70629  
                        ffmpeg | CVE-2026-70632   | https://security-tracker.debian.org/tracker/CVE-2026-70632  
                        ffmpeg | CVE-2026-125070  | https://security-tracker.debian.org/tracker/CVE-2026-125070 
                        ffmpeg | CVE-2026-125064  | https://security-tracker.debian.org/tracker/CVE-2026-125064 
                        ffmpeg | CVE-2026-125073  | https://security-tracker.debian.org/tracker/CVE-2026-125073 
                        ffmpeg | CVE-2026-125068  | https://security-tracker.debian.org/tracker/CVE-2026-125068 
                        ffmpeg | CVE-2026-125069  | https://security-tracker.debian.org/tracker/CVE-2026-125069 
                        ffmpeg | CVE-2026-125067  | https://security-tracker.debian.org/tracker/CVE-2026-125067 
                        ffmpeg | CVE-2026-125097  | https://security-tracker.debian.org/tracker/CVE-2026-125097 
                        ffmpeg | CVE-2026-125065  | https://security-tracker.debian.org/tracker/CVE-2026-125065 
                        ffmpeg | CVE-2026-125099  | https://security-tracker.debian.org/tracker/CVE-2026-125099 
                        ffmpeg | CVE-2026-125071  | https://security-tracker.debian.org/tracker/CVE-2026-125071 
                        ffmpeg | CVE-2026-125096  | https://security-tracker.debian.org/tracker/CVE-2026-125096 
                        ffmpeg | CVE-2026-125066  | https://security-tracker.debian.org/tracker/CVE-2026-125066 
                        ffmpeg | CVE-2026-125098  | https://security-tracker.debian.org/tracker/CVE-2026-125098 
                        ffmpeg | CVE-2026-125095  | https://security-tracker.debian.org/tracker/CVE-2026-125095 
                        ffmpeg | CVE-2026-125072  | https://security-tracker.debian.org/tracker/CVE-2026-125072 
                        ffmpeg | CVE-2026-125102  | https://security-tracker.debian.org/tracker/CVE-2026-125102 
                        ffmpeg | CVE-2026-125178  | https://security-tracker.debian.org/tracker/CVE-2026-125178 
                        ffmpeg | CVE-2026-125185  | https://security-tracker.debian.org/tracker/CVE-2026-125185 
                        ffmpeg | CVE-2026-125177  | https://security-tracker.debian.org/tracker/CVE-2026-125177 
                        ffmpeg | CVE-2026-125186  | https://security-tracker.debian.org/tracker/CVE-2026-125186 
                        ffmpeg | CVE-2026-125179  | https://security-tracker.debian.org/tracker/CVE-2026-125179 
                        ffmpeg | CVE-2026-125194  | https://security-tracker.debian.org/tracker/CVE-2026-125194 
                        ffmpeg | CVE-2026-125188  | https://security-tracker.debian.org/tracker/CVE-2026-125188 
                        ffmpeg | CVE-2026-125171  | https://security-tracker.debian.org/tracker/CVE-2026-125171 
                        ffmpeg | CVE-2026-125182  | https://security-tracker.debian.org/tracker/CVE-2026-125182 
                        ffmpeg | CVE-2026-125183  | https://security-tracker.debian.org/tracker/CVE-2026-125183 
                        ffmpeg | CVE-2026-125197  | https://security-tracker.debian.org/tracker/CVE-2026-125197 
                        ffmpeg | CVE-2026-125103  | https://security-tracker.debian.org/tracker/CVE-2026-125103 
                        ffmpeg | CVE-2026-125101  | https://security-tracker.debian.org/tracker/CVE-2026-125101 
                        ffmpeg | CVE-2026-125187  | https://security-tracker.debian.org/tracker/CVE-2026-125187 
                        ffmpeg | CVE-2026-125193  | https://security-tracker.debian.org/tracker/CVE-2026-125193 
                        ffmpeg | CVE-2026-125198  | https://security-tracker.debian.org/tracker/CVE-2026-125198 
                        ffmpeg | CVE-2026-125184  | https://security-tracker.debian.org/tracker/CVE-2026-125184 
                        ffmpeg | CVE-2026-125100  | https://security-tracker.debian.org/tracker/CVE-2026-125100 
                        ffmpeg | CVE-2026-125195  | https://security-tracker.debian.org/tracker/CVE-2026-125195 
                        ffmpeg | CVE-2026-125192  | https://security-tracker.debian.org/tracker/CVE-2026-125192 
                        ffmpeg | CVE-2026-125170  | https://security-tracker.debian.org/tracker/CVE-2026-125170 
                        ffmpeg | CVE-2026-125181  | https://security-tracker.debian.org/tracker/CVE-2026-125181 
                        ffmpeg | CVE-2026-125176  | https://security-tracker.debian.org/tracker/CVE-2026-125176 
                        ffmpeg | CVE-2026-125104  | https://security-tracker.debian.org/tracker/CVE-2026-125104 
                        ffmpeg | CVE-2026-125175  | https://security-tracker.debian.org/tracker/CVE-2026-125175 
                        ffmpeg | CVE-2026-125191  | https://security-tracker.debian.org/tracker/CVE-2026-125191 
                        ffmpeg | CVE-2026-125174  | https://security-tracker.debian.org/tracker/CVE-2026-125174 
                        ffmpeg | CVE-2026-125190  | https://security-tracker.debian.org/tracker/CVE-2026-125190 
                        ffmpeg | CVE-2026-30998   | https://security-tracker.debian.org/tracker/CVE-2026-30998  
                        ffmpeg | CVE-2026-30997   | https://security-tracker.debian.org/tracker/CVE-2026-30997  
                        ffmpeg | CVE-2026-30999   | https://security-tracker.debian.org/tracker/CVE-2026-30999  
                       flannel | CVE-2026-32241   | https://security-tracker.debian.org/tracker/CVE-2026-32241  
                       freerdp | CVE-2026-55648   | https://security-tracker.debian.org/tracker/CVE-2026-55648  
                       freerdp | CVE-2026-137077  | https://security-tracker.debian.org/tracker/CVE-2026-137077 
                       freerdp | CVE-2026-27951   | https://security-tracker.debian.org/tracker/CVE-2026-27951  
                       freerdp | CVE-2026-27950   | https://security-tracker.debian.org/tracker/CVE-2026-27950  
                       freerdp | CVE-2026-91962   | https://security-tracker.debian.org/tracker/CVE-2026-91962  
                       freerdp | CVE-2026-91960   | https://security-tracker.debian.org/tracker/CVE-2026-91960  
                       freerdp | CVE-2026-91954   | https://security-tracker.debian.org/tracker/CVE-2026-91954  
                       freerdp | CVE-2026-91961   | https://security-tracker.debian.org/tracker/CVE-2026-91961  
                       freerdp | CVE-2026-91946   | https://security-tracker.debian.org/tracker/CVE-2026-91946  
                       freerdp | CVE-2026-91947   | https://security-tracker.debian.org/tracker/CVE-2026-91947  
                       freerdp | CVE-2026-91957   | https://security-tracker.debian.org/tracker/CVE-2026-91957  
                       freerdp | CVE-2026-91959   | https://security-tracker.debian.org/tracker/CVE-2026-91959  
                       freerdp | CVE-2026-91956   | https://security-tracker.debian.org/tracker/CVE-2026-91956  
                       freerdp | CVE-2026-91955   | https://security-tracker.debian.org/tracker/CVE-2026-91955  
                       freerdp | CVE-2026-91950   | https://security-tracker.debian.org/tracker/CVE-2026-91950  
                       freerdp | CVE-2026-91964   | https://security-tracker.debian.org/tracker/CVE-2026-91964  
                       freerdp | CVE-2026-91963   | https://security-tracker.debian.org/tracker/CVE-2026-91963  
                       freerdp | CVE-2026-91953   | https://security-tracker.debian.org/tracker/CVE-2026-91953  
                       freerdp | CVE-2026-22854   | https://security-tracker.debian.org/tracker/CVE-2026-22854  
                       freerdp | CVE-2026-22851   | https://security-tracker.debian.org/tracker/CVE-2026-22851  
                       freerdp | CVE-2026-22859   | https://security-tracker.debian.org/tracker/CVE-2026-22859  
                       freerdp | CVE-2026-22857   | https://security-tracker.debian.org/tracker/CVE-2026-22857  
                       freerdp | CVE-2026-22858   | https://security-tracker.debian.org/tracker/CVE-2026-22858  
                       freerdp | CVE-2026-22853   | https://security-tracker.debian.org/tracker/CVE-2026-22853  
                       freerdp | CVE-2026-22855   | https://security-tracker.debian.org/tracker/CVE-2026-22855  
                       freerdp | CVE-2026-22856   | https://security-tracker.debian.org/tracker/CVE-2026-22856  
                       freerdp | CVE-2026-22852   | https://security-tracker.debian.org/tracker/CVE-2026-22852  
                       freerdp | CVE-2026-145068  | https://security-tracker.debian.org/tracker/CVE-2026-145068 
                       freerdp | CVE-2026-145044  | https://security-tracker.debian.org/tracker/CVE-2026-145044 
                       freerdp | CVE-2026-145087  | https://security-tracker.debian.org/tracker/CVE-2026-145087 
                       freerdp | CVE-2026-145046  | https://security-tracker.debian.org/tracker/CVE-2026-145046 
                       freerdp | CVE-2026-145084  | https://security-tracker.debian.org/tracker/CVE-2026-145084 
                       freerdp | CVE-2026-145090  | https://security-tracker.debian.org/tracker/CVE-2026-145090 
                       freerdp | CVE-2026-145027  | https://security-tracker.debian.org/tracker/CVE-2026-145027 
                       freerdp | CVE-2026-109677  | https://security-tracker.debian.org/tracker/CVE-2026-109677 
                       freerdp | CVE-2026-137454  | https://security-tracker.debian.org/tracker/CVE-2026-137454 
                       freerdp | CVE-2026-137456  | https://security-tracker.debian.org/tracker/CVE-2026-137456 
                       freerdp | CVE-2026-137452  | https://security-tracker.debian.org/tracker/CVE-2026-137452 
                       freerdp | CVE-2026-137462  | https://security-tracker.debian.org/tracker/CVE-2026-137462 
                       freerdp | CVE-2026-137455  | https://security-tracker.debian.org/tracker/CVE-2026-137455 
                       freerdp | CVE-2026-137453  | https://security-tracker.debian.org/tracker/CVE-2026-137453 
                       freerdp | CVE-2026-137459  | https://security-tracker.debian.org/tracker/CVE-2026-137459 
                       freerdp | CVE-2026-68579   | https://security-tracker.debian.org/tracker/CVE-2026-68579  
                       freerdp | CVE-2026-68580   | https://security-tracker.debian.org/tracker/CVE-2026-68580  
                       freerdp | CVE-2026-110832  | https://security-tracker.debian.org/tracker/CVE-2026-110832 
                       freerdp | CVE-2026-110837  | https://security-tracker.debian.org/tracker/CVE-2026-110837 
                       freerdp | CVE-2026-110834  | https://security-tracker.debian.org/tracker/CVE-2026-110834 
                       freerdp | CVE-2026-110830  | https://security-tracker.debian.org/tracker/CVE-2026-110830 
                       freerdp | CVE-2026-67288   | https://security-tracker.debian.org/tracker/CVE-2026-67288  
                       freerdp | CVE-2026-67290   | https://security-tracker.debian.org/tracker/CVE-2026-67290  
                       freerdp | CVE-2026-67294   | https://security-tracker.debian.org/tracker/CVE-2026-67294  
                       freerdp | CVE-2026-67289   | https://security-tracker.debian.org/tracker/CVE-2026-67289  
                       freerdp | CVE-2026-67293   | https://security-tracker.debian.org/tracker/CVE-2026-67293  
                       freerdp | CVE-2026-67296   | https://security-tracker.debian.org/tracker/CVE-2026-67296  
                       freerdp | CVE-2026-67295   | https://security-tracker.debian.org/tracker/CVE-2026-67295  
                       freerdp | CVE-2026-67299   | https://security-tracker.debian.org/tracker/CVE-2026-67299  
                       freerdp | CVE-2026-67298   | https://security-tracker.debian.org/tracker/CVE-2026-67298  
                       freerdp | CVE-2026-67291   | https://security-tracker.debian.org/tracker/CVE-2026-67291  
                       freerdp | CVE-2026-67297   | https://security-tracker.debian.org/tracker/CVE-2026-67297  
                       freerdp | CVE-2026-67292   | https://security-tracker.debian.org/tracker/CVE-2026-67292  
                       freerdp | CVE-2026-29775   | https://security-tracker.debian.org/tracker/CVE-2026-29775  
                       freerdp | CVE-2026-29776   | https://security-tracker.debian.org/tracker/CVE-2026-29776  
                       freerdp | CVE-2026-29774   | https://security-tracker.debian.org/tracker/CVE-2026-29774  
                       freerdp | CVE-2026-64624   | https://security-tracker.debian.org/tracker/CVE-2026-64624  
                       freerdp | CVE-2026-64620   | https://security-tracker.debian.org/tracker/CVE-2026-64620  
                       freerdp | CVE-2026-31897   | https://security-tracker.debian.org/tracker/CVE-2026-31897  
                       freerdp | CVE-2026-31885   | https://security-tracker.debian.org/tracker/CVE-2026-31885  
                       freerdp | CVE-2026-31883   | https://security-tracker.debian.org/tracker/CVE-2026-31883  
                       freerdp | CVE-2026-31806   | https://security-tracker.debian.org/tracker/CVE-2026-31806  
                       freerdp | CVE-2026-31884   | https://security-tracker.debian.org/tracker/CVE-2026-31884  
                       freerdp | CVE-2026-27015   | https://security-tracker.debian.org/tracker/CVE-2026-27015  
                       freerdp | CVE-2026-33995   | https://security-tracker.debian.org/tracker/CVE-2026-33995  
                       freerdp | CVE-2026-33986   | https://security-tracker.debian.org/tracker/CVE-2026-33986  
                       freerdp | CVE-2026-33983   | https://security-tracker.debian.org/tracker/CVE-2026-33983  
                       freerdp | CVE-2026-33985   | https://security-tracker.debian.org/tracker/CVE-2026-33985  
                       freerdp | CVE-2026-33987   | https://security-tracker.debian.org/tracker/CVE-2026-33987  
                       freerdp | CVE-2026-33977   | https://security-tracker.debian.org/tracker/CVE-2026-33977  
                       freerdp | CVE-2026-33984   | https://security-tracker.debian.org/tracker/CVE-2026-33984  
                       freerdp | CVE-2026-33952   | https://security-tracker.debian.org/tracker/CVE-2026-33952  
                       freerdp | CVE-2026-33982   | https://security-tracker.debian.org/tracker/CVE-2026-33982  
                       freerdp | CVE-2026-40254   | https://security-tracker.debian.org/tracker/CVE-2026-40254  
                       freerdp | CVE-2026-55191   | https://security-tracker.debian.org/tracker/CVE-2026-55191  
                       freerdp | CVE-2026-55192   | https://security-tracker.debian.org/tracker/CVE-2026-55192  
                       freerdp | CVE-2026-55193   | https://security-tracker.debian.org/tracker/CVE-2026-55193  
                       freerdp | CVE-2026-55194   | https://security-tracker.debian.org/tracker/CVE-2026-55194  
                       freerdp | CVE-2026-26271   | https://security-tracker.debian.org/tracker/CVE-2026-26271  
                       freerdp | CVE-2026-24491   | https://security-tracker.debian.org/tracker/CVE-2026-24491  
                       freerdp | CVE-2026-57157   | https://security-tracker.debian.org/tracker/CVE-2026-57157  
                       freerdp | CVE-2026-57156   | https://security-tracker.debian.org/tracker/CVE-2026-57156  
                       freerdp | CVE-2026-40033   | https://security-tracker.debian.org/tracker/CVE-2026-40033  
                       freerdp | CVE-2026-26986   | https://security-tracker.debian.org/tracker/CVE-2026-26986  
                       freerdp | CVE-2026-26965   | https://security-tracker.debian.org/tracker/CVE-2026-26965  
                       freerdp | CVE-2026-26955   | https://security-tracker.debian.org/tracker/CVE-2026-26955  
                       freerdp | CVE-2026-121411  | https://security-tracker.debian.org/tracker/CVE-2026-121411 
                       freerdp | CVE-2026-121406  | https://security-tracker.debian.org/tracker/CVE-2026-121406 
                       freerdp | CVE-2026-121407  | https://security-tracker.debian.org/tracker/CVE-2026-121407 
                       freerdp | CVE-2026-121408  | https://security-tracker.debian.org/tracker/CVE-2026-121408 
                       freerdp | CVE-2026-121409  | https://security-tracker.debian.org/tracker/CVE-2026-121409 
                       freerdp | CVE-2026-121403  | https://security-tracker.debian.org/tracker/CVE-2026-121403 
                       freerdp | CVE-2026-121405  | https://security-tracker.debian.org/tracker/CVE-2026-121405 
                       freerdp | CVE-2026-121404  | https://security-tracker.debian.org/tracker/CVE-2026-121404 
                       freerdp | CVE-2026-121401  | https://security-tracker.debian.org/tracker/CVE-2026-121401 
                       freerdp | CVE-2026-121402  | https://security-tracker.debian.org/tracker/CVE-2026-121402 
                       freerdp | CVE-2026-121410  | https://security-tracker.debian.org/tracker/CVE-2026-121410 
                       freerdp | CVE-2026-121400  | https://security-tracker.debian.org/tracker/CVE-2026-121400 
                       freerdp | CVE-2026-56297   | https://security-tracker.debian.org/tracker/CVE-2026-56297  
                       freerdp | CVE-2026-24677   | https://security-tracker.debian.org/tracker/CVE-2026-24677  
                       freerdp | CVE-2026-24678   | https://security-tracker.debian.org/tracker/CVE-2026-24678  
                       freerdp | CVE-2026-24680   | https://security-tracker.debian.org/tracker/CVE-2026-24680  
                       freerdp | CVE-2026-45700   | https://security-tracker.debian.org/tracker/CVE-2026-45700  
                       freerdp | CVE-2026-111373  | https://security-tracker.debian.org/tracker/CVE-2026-111373 
                       freerdp | CVE-2026-111382  | https://security-tracker.debian.org/tracker/CVE-2026-111382 
                       freerdp | CVE-2026-111381  | https://security-tracker.debian.org/tracker/CVE-2026-111381 
                       freerdp | CVE-2026-111379  | https://security-tracker.debian.org/tracker/CVE-2026-111379 
                       freerdp | CVE-2026-111377  | https://security-tracker.debian.org/tracker/CVE-2026-111377 
                       freerdp | CVE-2026-67306   | https://security-tracker.debian.org/tracker/CVE-2026-67306  
                       freerdp | CVE-2026-67303   | https://security-tracker.debian.org/tracker/CVE-2026-67303  
                       freerdp | CVE-2026-67301   | https://security-tracker.debian.org/tracker/CVE-2026-67301  
                       freerdp | CVE-2026-67304   | https://security-tracker.debian.org/tracker/CVE-2026-67304  
                       freerdp | CVE-2026-67300   | https://security-tracker.debian.org/tracker/CVE-2026-67300  
                       freerdp | CVE-2026-67305   | https://security-tracker.debian.org/tracker/CVE-2026-67305  
                       freerdp | CVE-2026-67302   | https://security-tracker.debian.org/tracker/CVE-2026-67302  
                       freerdp | CVE-2026-125394  | https://security-tracker.debian.org/tracker/CVE-2026-125394 
                       freerdp | CVE-2026-109247  | https://security-tracker.debian.org/tracker/CVE-2026-109247 
                       freerdp | CVE-2026-109254  | https://security-tracker.debian.org/tracker/CVE-2026-109254 
                       freerdp | CVE-2026-109242  | https://security-tracker.debian.org/tracker/CVE-2026-109242 
                       freerdp | CVE-2026-109241  | https://security-tracker.debian.org/tracker/CVE-2026-109241 
                       freerdp | CVE-2026-109244  | https://security-tracker.debian.org/tracker/CVE-2026-109244 
                       freerdp | CVE-2026-109251  | https://security-tracker.debian.org/tracker/CVE-2026-109251 
                       freerdp | CVE-2026-109246  | https://security-tracker.debian.org/tracker/CVE-2026-109246 
                       freerdp | CVE-2026-85090   | https://security-tracker.debian.org/tracker/CVE-2026-85090  
                       freerdp | CVE-2026-55827   | https://security-tracker.debian.org/tracker/CVE-2026-55827  
                       freerdp | CVE-2026-23883   | https://security-tracker.debian.org/tracker/CVE-2026-23883  
                       freerdp | CVE-2026-23884   | https://security-tracker.debian.org/tracker/CVE-2026-23884  
                       freerdp | CVE-2026-114047  | https://security-tracker.debian.org/tracker/CVE-2026-114047 
                       freerdp | CVE-2026-114043  | https://security-tracker.debian.org/tracker/CVE-2026-114043 
                       freerdp | CVE-2026-114044  | https://security-tracker.debian.org/tracker/CVE-2026-114044 
                       freerdp | CVE-2026-114045  | https://security-tracker.debian.org/tracker/CVE-2026-114045 
                       freerdp | CVE-2026-44422   | https://security-tracker.debian.org/tracker/CVE-2026-44422  
                       freerdp | CVE-2026-44420   | https://security-tracker.debian.org/tracker/CVE-2026-44420  
                       freerdp | CVE-2026-44421   | https://security-tracker.debian.org/tracker/CVE-2026-44421  
                       freerdp | CVE-2026-23732   | https://security-tracker.debian.org/tracker/CVE-2026-23732  
                       freerdp | CVE-2026-121386  | https://security-tracker.debian.org/tracker/CVE-2026-121386 
                       freerdp | CVE-2026-121392  | https://security-tracker.debian.org/tracker/CVE-2026-121392 
                       freerdp | CVE-2026-121387  | https://security-tracker.debian.org/tracker/CVE-2026-121387 
                       freerdp | CVE-2026-121399  | https://security-tracker.debian.org/tracker/CVE-2026-121399 
                       freerdp | CVE-2026-121397  | https://security-tracker.debian.org/tracker/CVE-2026-121397 
                       freerdp | CVE-2026-121398  | https://security-tracker.debian.org/tracker/CVE-2026-121398 
                       freerdp | CVE-2026-73242   | https://security-tracker.debian.org/tracker/CVE-2026-73242  
                       freerdp | CVE-2026-73241   | https://security-tracker.debian.org/tracker/CVE-2026-73241  
                       freerdp | CVE-2026-109941  | https://security-tracker.debian.org/tracker/CVE-2026-109941 
                       freerdp | CVE-2026-109942  | https://security-tracker.debian.org/tracker/CVE-2026-109942 
                       freerdp | CVE-2026-63633   | https://security-tracker.debian.org/tracker/CVE-2026-63633  
                       freerdp | CVE-2026-63652   | https://security-tracker.debian.org/tracker/CVE-2026-63652  
                       freerdp | CVE-2026-63117   | https://security-tracker.debian.org/tracker/CVE-2026-63117  
                       freerdp | CVE-2026-134763  | https://security-tracker.debian.org/tracker/CVE-2026-134763 
                       freerdp | CVE-2026-66401   | https://security-tracker.debian.org/tracker/CVE-2026-66401  
                       freerdp | CVE-2026-66402   | https://security-tracker.debian.org/tracker/CVE-2026-66402  
                       freerdp | CVE-2026-55564   | https://security-tracker.debian.org/tracker/CVE-2026-55564  
                       freerdp | CVE-2026-25959   | https://security-tracker.debian.org/tracker/CVE-2026-25959  
                       freerdp | CVE-2026-25954   | https://security-tracker.debian.org/tracker/CVE-2026-25954  
                       freerdp | CVE-2026-25952   | https://security-tracker.debian.org/tracker/CVE-2026-25952  
                       freerdp | CVE-2026-25942   | https://security-tracker.debian.org/tracker/CVE-2026-25942  
                       freerdp | CVE-2026-25955   | https://security-tracker.debian.org/tracker/CVE-2026-25955  
                       freerdp | CVE-2026-25997   | https://security-tracker.debian.org/tracker/CVE-2026-25997  
                       freerdp | CVE-2026-25953   | https://security-tracker.debian.org/tracker/CVE-2026-25953  
                       freerdp | CVE-2026-121963  | https://security-tracker.debian.org/tracker/CVE-2026-121963 
                       freerdp | CVE-2026-121955  | https://security-tracker.debian.org/tracker/CVE-2026-121955 
                       freerdp | CVE-2026-121950  | https://security-tracker.debian.org/tracker/CVE-2026-121950 
                       freerdp | CVE-2026-121957  | https://security-tracker.debian.org/tracker/CVE-2026-121957 
                       freerdp | CVE-2026-121964  | https://security-tracker.debian.org/tracker/CVE-2026-121964 
                       freerdp | CVE-2026-121956  | https://security-tracker.debian.org/tracker/CVE-2026-121956 
                       freerdp | CVE-2026-121959  | https://security-tracker.debian.org/tracker/CVE-2026-121959 
                       freerdp | CVE-2026-121961  | https://security-tracker.debian.org/tracker/CVE-2026-121961 
                       freerdp | CVE-2026-121958  | https://security-tracker.debian.org/tracker/CVE-2026-121958 
                       freerdp | CVE-2026-121962  | https://security-tracker.debian.org/tracker/CVE-2026-121962 
                       freerdp | CVE-2026-121952  | https://security-tracker.debian.org/tracker/CVE-2026-121952 
                       freerdp | CVE-2026-121953  | https://security-tracker.debian.org/tracker/CVE-2026-121953 
                       freerdp | CVE-2026-121954  | https://security-tracker.debian.org/tracker/CVE-2026-121954 
                       freerdp | CVE-2026-121960  | https://security-tracker.debian.org/tracker/CVE-2026-121960 
                gcc-bare-metal | CVE-2023-4039    | https://security-tracker.debian.org/tracker/CVE-2023-4039   
                          gdal | CVE-2026-49014   | https://security-tracker.debian.org/tracker/CVE-2026-49014  
                          gdal | CVE-2026-8088    | https://security-tracker.debian.org/tracker/CVE-2026-8088   
                          gdal | CVE-2026-8087    | https://security-tracker.debian.org/tracker/CVE-2026-8087   
                          gdal | CVE-2026-8084    | https://security-tracker.debian.org/tracker/CVE-2026-8084   
                          gdal | CVE-2026-8086    | https://security-tracker.debian.org/tracker/CVE-2026-8086   
                          gdal | CVE-2026-8212    | https://security-tracker.debian.org/tracker/CVE-2026-8212   
                          gdal | CVE-2026-8213    | https://security-tracker.debian.org/tracker/CVE-2026-8213   
                    gdk-pixbuf | CVE-2026-5201    | https://security-tracker.debian.org/tracker/CVE-2026-5201   
                         glibc | CVE-2026-5435    | https://security-tracker.debian.org/tracker/CVE-2026-5435   
                         glibc | CVE-2026-6238    | https://security-tracker.debian.org/tracker/CVE-2026-6238   
                         gnupg | CVE-2006-3082    | https://security-tracker.debian.org/tracker/CVE-2006-3082   
                         gnupg | CVE-2011-2207    | https://security-tracker.debian.org/tracker/CVE-2011-2207   
                         gnupg | CVE-2015-1606    | https://security-tracker.debian.org/tracker/CVE-2015-1606   
                         gnupg | CVE-2018-12020   | https://security-tracker.debian.org/tracker/CVE-2018-12020  
                         gnupg | CVE-2019-13050   | https://security-tracker.debian.org/tracker/CVE-2019-13050  
                         gnupg | CVE-2019-14855   | https://security-tracker.debian.org/tracker/CVE-2019-14855  
                         gnupg | CVE-2022-34903   | https://security-tracker.debian.org/tracker/CVE-2022-34903  
                         gnupg | CVE-2025-30258   | https://security-tracker.debian.org/tracker/CVE-2025-30258  
                         gnupg | CVE-2025-68973   | https://security-tracker.debian.org/tracker/CVE-2025-68973  
                         gnupg | CVE-2025-68972   | https://security-tracker.debian.org/tracker/CVE-2025-68972  
                         grub2 | CVE-2025-61662   | https://security-tracker.debian.org/tracker/CVE-2025-61662  
             gst1-plugins-good | CVE-2026-46470   | https://security-tracker.debian.org/tracker/CVE-2026-46470  
             gst1-plugins-good | CVE-2026-46469   | https://security-tracker.debian.org/tracker/CVE-2026-46469  
                    gstreamer1 | CVE-2025-47183   | https://security-tracker.debian.org/tracker/CVE-2025-47183  
                    gstreamer1 | CVE-2025-3887    | https://security-tracker.debian.org/tracker/CVE-2025-3887   
                    gstreamer1 | CVE-2025-47219   | https://security-tracker.debian.org/tracker/CVE-2025-47219  
                    gstreamer1 | CVE-2025-2759    | https://security-tracker.debian.org/tracker/CVE-2025-2759   
                    gstreamer1 | CVE-2025-47808   | https://security-tracker.debian.org/tracker/CVE-2025-47808  
                    gstreamer1 | CVE-2025-47806   | https://security-tracker.debian.org/tracker/CVE-2025-47806  
                    gstreamer1 | CVE-2025-47807   | https://security-tracker.debian.org/tracker/CVE-2025-47807  
                    gstreamer1 | CVE-2026-73433   | https://security-tracker.debian.org/tracker/CVE-2026-73433  
                    gstreamer1 | CVE-2026-73434   | https://security-tracker.debian.org/tracker/CVE-2026-73434  
                    gstreamer1 | CVE-2026-1940    | https://security-tracker.debian.org/tracker/CVE-2026-1940   
                    gstreamer1 | CVE-2026-2921    | https://security-tracker.debian.org/tracker/CVE-2026-2921   
                    gstreamer1 | CVE-2026-2923    | https://security-tracker.debian.org/tracker/CVE-2026-2923   
                    gstreamer1 | CVE-2026-2920    | https://security-tracker.debian.org/tracker/CVE-2026-2920   
                    gstreamer1 | CVE-2026-2922    | https://security-tracker.debian.org/tracker/CVE-2026-2922   
                    gstreamer1 | CVE-2026-18299   | https://security-tracker.debian.org/tracker/CVE-2026-18299  
                    gstreamer1 | CVE-2026-18297   | https://security-tracker.debian.org/tracker/CVE-2026-18297  
                    gstreamer1 | CVE-2026-18296   | https://security-tracker.debian.org/tracker/CVE-2026-18296  
                    gstreamer1 | CVE-2026-18298   | https://security-tracker.debian.org/tracker/CVE-2026-18298  
                    gstreamer1 | CVE-2026-18295   | https://security-tracker.debian.org/tracker/CVE-2026-18295  
                    gstreamer1 | CVE-2026-3081    | https://security-tracker.debian.org/tracker/CVE-2026-3081   
                    gstreamer1 | CVE-2026-3084    | https://security-tracker.debian.org/tracker/CVE-2026-3084   
                    gstreamer1 | CVE-2026-3085    | https://security-tracker.debian.org/tracker/CVE-2026-3085   
                    gstreamer1 | CVE-2026-3083    | https://security-tracker.debian.org/tracker/CVE-2026-3083   
                    gstreamer1 | CVE-2026-3086    | https://security-tracker.debian.org/tracker/CVE-2026-3086   
                    gstreamer1 | CVE-2026-3082    | https://security-tracker.debian.org/tracker/CVE-2026-3082   
                          gzip | CVE-2026-41991   | https://security-tracker.debian.org/tracker/CVE-2026-41991  
                          gzip | CVE-2026-41992   | https://security-tracker.debian.org/tracker/CVE-2026-41992  
                       haproxy | CVE-2026-33555   | https://security-tracker.debian.org/tracker/CVE-2026-33555  
                         hplip | CVE-2025-43023   | https://security-tracker.debian.org/tracker/CVE-2025-43023  
                         hplip | CVE-2026-91101   | https://security-tracker.debian.org/tracker/CVE-2026-91101  
                         hplip | CVE-2026-91102   | https://security-tracker.debian.org/tracker/CVE-2026-91102  
                         hplip | CVE-2026-91105   | https://security-tracker.debian.org/tracker/CVE-2026-91105  
                         hplip | CVE-2026-91106   | https://security-tracker.debian.org/tracker/CVE-2026-91106  
                         hplip | CVE-2026-91103   | https://security-tracker.debian.org/tracker/CVE-2026-91103  
                         hplip | CVE-2026-91104   | https://security-tracker.debian.org/tracker/CVE-2026-91104  
                         hplip | CVE-2026-91100   | https://security-tracker.debian.org/tracker/CVE-2026-91100  
                         hplip | CVE-2026-91099   | https://security-tracker.debian.org/tracker/CVE-2026-91099  
                         hplip | CVE-2026-91098   | https://security-tracker.debian.org/tracker/CVE-2026-91098  
                         hplip | CVE-2026-91097   | https://security-tracker.debian.org/tracker/CVE-2026-91097  
                         hplip | CVE-2026-8632    | https://security-tracker.debian.org/tracker/CVE-2026-8632   
                         hplip | CVE-2026-8631    | https://security-tracker.debian.org/tracker/CVE-2026-8631   
                   imagemagick | CVE-2017-5506    | https://security-tracker.debian.org/tracker/CVE-2017-5506   
                         jhead | CVE-2025-44906   | https://security-tracker.debian.org/tracker/CVE-2025-44906  
            libglib2-bootstrap | CVE-2026-58016   | https://security-tracker.debian.org/tracker/CVE-2026-58016  
                        libidn | CVE-2026-57053   | https://security-tracker.debian.org/tracker/CVE-2026-57053  
                       libkrb5 | CVE-2026-40355   | https://security-tracker.debian.org/tracker/CVE-2026-40355  
                       libkrb5 | CVE-2026-40356   | https://security-tracker.debian.org/tracker/CVE-2026-40356  
                        libmad | CVE-2018-7263    | https://security-tracker.debian.org/tracker/CVE-2018-7263   
                      libpjsip | CVE-2026-57163   | https://security-tracker.debian.org/tracker/CVE-2026-57163  
                      libpjsip | CVE-2026-57162   | https://security-tracker.debian.org/tracker/CVE-2026-57162  
                      libpjsip | CVE-2026-57160   | https://security-tracker.debian.org/tracker/CVE-2026-57160  
                      libpjsip | CVE-2026-57164   | https://security-tracker.debian.org/tracker/CVE-2026-57164  
                      libpjsip | CVE-2026-57161   | https://security-tracker.debian.org/tracker/CVE-2026-57161  
                      libpjsip | CVE-2026-57166   | https://security-tracker.debian.org/tracker/CVE-2026-57166  
                      libpjsip | CVE-2026-57159   | https://security-tracker.debian.org/tracker/CVE-2026-57159  
                      libpjsip | CVE-2026-57165   | https://security-tracker.debian.org/tracker/CVE-2026-57165  
                      libpjsip | CVE-2026-84975   | https://security-tracker.debian.org/tracker/CVE-2026-84975  
                      libpjsip | CVE-2026-77396   | https://security-tracker.debian.org/tracker/CVE-2026-77396  
                      libplist | CVE-2017-5834    | https://security-tracker.debian.org/tracker/CVE-2017-5834   
                      libplist | CVE-2017-5836    | https://security-tracker.debian.org/tracker/CVE-2017-5836   
                      libplist | CVE-2017-5835    | https://security-tracker.debian.org/tracker/CVE-2017-5835   
                        libraw | CVE-2026-5342    | https://security-tracker.debian.org/tracker/CVE-2026-5342   
                        libraw | CVE-2026-5318    | https://security-tracker.debian.org/tracker/CVE-2026-5318   
                    libsndfile | CVE-2024-50613   | https://security-tracker.debian.org/tracker/CVE-2024-50613  
                    libsndfile | CVE-2025-52194   | https://security-tracker.debian.org/tracker/CVE-2025-52194  
                    libsndfile | CVE-2025-56226   | https://security-tracker.debian.org/tracker/CVE-2025-56226  
                    libsndfile | CVE-2026-37555   | https://security-tracker.debian.org/tracker/CVE-2026-37555  
                       libsolv | CVE-2026-9150    | https://security-tracker.debian.org/tracker/CVE-2026-9150   
                       libsolv | CVE-2026-9149    | https://security-tracker.debian.org/tracker/CVE-2026-9149   
                       libsoup | CVE-2026-102560  | https://security-tracker.debian.org/tracker/CVE-2026-102560 
                       libsoup | CVE-2026-102558  | https://security-tracker.debian.org/tracker/CVE-2026-102558 
                       libsoup | CVE-2026-102555  | https://security-tracker.debian.org/tracker/CVE-2026-102555 
                       libsoup | CVE-2026-102556  | https://security-tracker.debian.org/tracker/CVE-2026-102556 
                       libsoup | CVE-2026-102559  | https://security-tracker.debian.org/tracker/CVE-2026-102559 
                       libsoup | CVE-2026-102557  | https://security-tracker.debian.org/tracker/CVE-2026-102557 
                       libssh2 | CVE-2026-58051   | https://security-tracker.debian.org/tracker/CVE-2026-58051  
                       libssh2 | CVE-2026-58050   | https://security-tracker.debian.org/tracker/CVE-2026-58050  
                    libtorrent | CVE-2016-5301    | https://security-tracker.debian.org/tracker/CVE-2016-5301   
                        libucl | CVE-2025-6499    | https://security-tracker.debian.org/tracker/CVE-2025-6499   
                        libucl | CVE-2026-0708    | https://security-tracker.debian.org/tracker/CVE-2026-0708   
                       libvips | CVE-2026-35590   | https://security-tracker.debian.org/tracker/CVE-2026-35590  
                       libvips | CVE-2026-35591   | https://security-tracker.debian.org/tracker/CVE-2026-35591  
                       libvips | CVE-2026-3146    | https://security-tracker.debian.org/tracker/CVE-2026-3146   
                       libvips | CVE-2026-3147    | https://security-tracker.debian.org/tracker/CVE-2026-3147   
                       libvips | CVE-2026-3145    | https://security-tracker.debian.org/tracker/CVE-2026-3145   
                       libvips | CVE-2026-33328   | https://security-tracker.debian.org/tracker/CVE-2026-33328  
                       libvips | CVE-2026-33327   | https://security-tracker.debian.org/tracker/CVE-2026-33327  
                       libvips | CVE-2026-2913    | https://security-tracker.debian.org/tracker/CVE-2026-2913   
                       libvirt | CVE-2024-2496    | https://security-tracker.debian.org/tracker/CVE-2024-2496   
                     llama-cpp | CVE-2026-27940   | https://security-tracker.debian.org/tracker/CVE-2026-27940  
                     llama-cpp | CVE-2026-107183  | https://security-tracker.debian.org/tracker/CVE-2026-107183 
                     llama-cpp | CVE-2026-119052  | https://security-tracker.debian.org/tracker/CVE-2026-119052 
                     llama-cpp | CVE-2026-43631   | https://security-tracker.debian.org/tracker/CVE-2026-43631  
                     llama-cpp | CVE-2026-43628   | https://security-tracker.debian.org/tracker/CVE-2026-43628  
                     llama-cpp | CVE-2026-43632   | https://security-tracker.debian.org/tracker/CVE-2026-43632  
                     llama-cpp | CVE-2026-43629   | https://security-tracker.debian.org/tracker/CVE-2026-43629  
                     llama-cpp | CVE-2026-43627   | https://security-tracker.debian.org/tracker/CVE-2026-43627  
                     llama-cpp | CVE-2026-116816  | https://security-tracker.debian.org/tracker/CVE-2026-116816 
                     llama-cpp | CVE-2026-34159   | https://security-tracker.debian.org/tracker/CVE-2026-34159  
                         lrzip | CVE-2025-9396    | https://security-tracker.debian.org/tracker/CVE-2025-9396   
                         lrzip | CVE-2025-15570   | https://security-tracker.debian.org/tracker/CVE-2025-15570  
                         lrzip | CVE-2025-15571   | https://security-tracker.debian.org/tracker/CVE-2025-15571  
                           lua | CVE-2014-5461    | https://security-tracker.debian.org/tracker/CVE-2014-5461   
                           lua | CVE-2021-43519   | https://security-tracker.debian.org/tracker/CVE-2021-43519  
                           lxc | CVE-2026-39402   | https://security-tracker.debian.org/tracker/CVE-2026-39402  
                       mariadb | CVE-2026-97380   | https://security-tracker.debian.org/tracker/CVE-2026-97380  
                       mariadb | CVE-2026-92262   | https://security-tracker.debian.org/tracker/CVE-2026-92262  
                       mariadb | CVE-2026-85745   | https://security-tracker.debian.org/tracker/CVE-2026-85745  
                       mariadb | CVE-2026-85746   | https://security-tracker.debian.org/tracker/CVE-2026-85746  
                       mariadb | CVE-2026-85985   | https://security-tracker.debian.org/tracker/CVE-2026-85985  
                       mariadb | CVE-2026-86047   | https://security-tracker.debian.org/tracker/CVE-2026-86047  
                       mariadb | CVE-2026-107822  | https://security-tracker.debian.org/tracker/CVE-2026-107822 
                       mariadb | CVE-2026-107823  | https://security-tracker.debian.org/tracker/CVE-2026-107823 
                       mariadb | CVE-2026-107814  | https://security-tracker.debian.org/tracker/CVE-2026-107814 
                       mariadb | CVE-2026-107816  | https://security-tracker.debian.org/tracker/CVE-2026-107816 
                       mariadb | CVE-2026-107818  | https://security-tracker.debian.org/tracker/CVE-2026-107818 
                       mariadb | CVE-2026-107817  | https://security-tracker.debian.org/tracker/CVE-2026-107817 
                       mariadb | CVE-2026-107815  | https://security-tracker.debian.org/tracker/CVE-2026-107815 
                       mariadb | CVE-2026-107821  | https://security-tracker.debian.org/tracker/CVE-2026-107821 
                      minetest | CVE-2026-41196   | https://security-tracker.debian.org/tracker/CVE-2026-41196  
                      minidlna | CVE-2023-47430   | https://security-tracker.debian.org/tracker/CVE-2023-47430  
                  modsecurity2 | CVE-2026-52747   | https://security-tracker.debian.org/tracker/CVE-2026-52747  
                  modsecurity2 | CVE-2026-30923   | https://security-tracker.debian.org/tracker/CVE-2026-30923  
                         mp4v2 | CVE-2023-33719   | https://security-tracker.debian.org/tracker/CVE-2023-33719  
                         mp4v2 | CVE-2023-33716   | https://security-tracker.debian.org/tracker/CVE-2023-33716  
                         mupdf | CVE-2025-71382   | https://security-tracker.debian.org/tracker/CVE-2025-71382  
                         mupdf | CVE-2025-46206   | https://security-tracker.debian.org/tracker/CVE-2025-46206  
                         mupdf | CVE-2026-7233    | https://security-tracker.debian.org/tracker/CVE-2026-7233   
                         mupdf | CVE-2026-40505   | https://security-tracker.debian.org/tracker/CVE-2026-40505  
                          mutt | CVE-2011-1429    | https://security-tracker.debian.org/tracker/CVE-2011-1429   
                       netdata | CVE-2025-71385   | https://security-tracker.debian.org/tracker/CVE-2025-71385  
                          nmap | CVE-2026-58058   | https://security-tracker.debian.org/tracker/CVE-2026-58058  
                          ogre | CVE-2025-11017   | https://security-tracker.debian.org/tracker/CVE-2025-11017  
                          ogre | CVE-2025-11014   | https://security-tracker.debian.org/tracker/CVE-2025-11014  
                    open-iscsi | CVE-2020-13987   | https://security-tracker.debian.org/tracker/CVE-2020-13987  
                      opendoas | CVE-2023-28339   | https://security-tracker.debian.org/tracker/CVE-2023-28339  
                openfpgaloader | CVE-2026-35170   | https://security-tracker.debian.org/tracker/CVE-2026-35170  
                openfpgaloader | CVE-2026-35176   | https://security-tracker.debian.org/tracker/CVE-2026-35176  
                       openssh | CVE-2007-2768    | https://security-tracker.debian.org/tracker/CVE-2007-2768   
                       openssh | CVE-2008-3844    | https://security-tracker.debian.org/tracker/CVE-2008-3844   
                       openssh | CVE-2023-51767   | https://security-tracker.debian.org/tracker/CVE-2023-51767  
                   openvmtools | CVE-2014-4199    | https://security-tracker.debian.org/tracker/CVE-2014-4199   
                   openvmtools | CVE-2014-4200    | https://security-tracker.debian.org/tracker/CVE-2014-4200   
                   openvmtools | CVE-2022-31693   | https://security-tracker.debian.org/tracker/CVE-2022-31693  
                   openvmtools | CVE-2022-22943   | https://security-tracker.debian.org/tracker/CVE-2022-22943  
                   openvmtools | CVE-2023-20867   | https://security-tracker.debian.org/tracker/CVE-2023-20867  
                   openvmtools | CVE-2023-20900   | https://security-tracker.debian.org/tracker/CVE-2023-20900  
                   openvmtools | CVE-2023-34057   | https://security-tracker.debian.org/tracker/CVE-2023-34057  
                   openvmtools | CVE-2023-34058   | https://security-tracker.debian.org/tracker/CVE-2023-34058  
                         p7zip | CVE-2017-17969   | https://security-tracker.debian.org/tracker/CVE-2017-17969  
                         p7zip | CVE-2018-5996    | https://security-tracker.debian.org/tracker/CVE-2018-5996   
                        parsec | CVE-2018-6651    | https://security-tracker.debian.org/tracker/CVE-2018-6651   
                        parsec | CVE-2023-37250   | https://security-tracker.debian.org/tracker/CVE-2023-37250  
       perl-lwp-protocol-https | CVE-2014-3230    | https://security-tracker.debian.org/tracker/CVE-2014-3230   
                           php | CVE-2007-3205    | https://security-tracker.debian.org/tracker/CVE-2007-3205   
                        podman | CVE-2022-2989    | https://security-tracker.debian.org/tracker/CVE-2022-2989   
                        podman | CVE-2026-57231   | https://security-tracker.debian.org/tracker/CVE-2026-57231  
                        podman | CVE-2026-55686   | https://security-tracker.debian.org/tracker/CVE-2026-55686  
                       prosody | CVE-2026-43506   | https://security-tracker.debian.org/tracker/CVE-2026-43506  
                       prosody | CVE-2026-43504   | https://security-tracker.debian.org/tracker/CVE-2026-43504  
                       prosody | CVE-2026-43505   | https://security-tracker.debian.org/tracker/CVE-2026-43505  
                       prosody | CVE-2026-43507   | https://security-tracker.debian.org/tracker/CVE-2026-43507  
                proxychains-ng | CVE-2025-34451   | https://security-tracker.debian.org/tracker/CVE-2025-34451  
                python-aiohttp | CVE-2026-47265   | https://security-tracker.debian.org/tracker/CVE-2026-47265  
                python-aiohttp | CVE-2026-69243   | https://security-tracker.debian.org/tracker/CVE-2026-69243  
                python-aiohttp | CVE-2026-69244   | https://security-tracker.debian.org/tracker/CVE-2026-69244  
                python-aiohttp | CVE-2026-111063  | https://security-tracker.debian.org/tracker/CVE-2026-111063 
                python-aiohttp | CVE-2026-111065  | https://security-tracker.debian.org/tracker/CVE-2026-111065 
                python-aiohttp | CVE-2026-111064  | https://security-tracker.debian.org/tracker/CVE-2026-111064 
                python-aiohttp | CVE-2026-111066  | https://security-tracker.debian.org/tracker/CVE-2026-111066 
                python-aiohttp | CVE-2026-54280   | https://security-tracker.debian.org/tracker/CVE-2026-54280  
                python-aiohttp | CVE-2026-54274   | https://security-tracker.debian.org/tracker/CVE-2026-54274  
                python-aiohttp | CVE-2026-54273   | https://security-tracker.debian.org/tracker/CVE-2026-54273  
                python-aiohttp | CVE-2026-54279   | https://security-tracker.debian.org/tracker/CVE-2026-54279  
                python-aiohttp | CVE-2026-54277   | https://security-tracker.debian.org/tracker/CVE-2026-54277  
                python-aiohttp | CVE-2026-54275   | https://security-tracker.debian.org/tracker/CVE-2026-54275  
                python-aiohttp | CVE-2026-54276   | https://security-tracker.debian.org/tracker/CVE-2026-54276  
                python-aiohttp | CVE-2026-54278   | https://security-tracker.debian.org/tracker/CVE-2026-54278  
                python-aiohttp | CVE-2026-128126  | https://security-tracker.debian.org/tracker/CVE-2026-128126 
                python-aiohttp | CVE-2026-128132  | https://security-tracker.debian.org/tracker/CVE-2026-128132 
                python-aiohttp | CVE-2026-128127  | https://security-tracker.debian.org/tracker/CVE-2026-128127 
                python-aiohttp | CVE-2026-128129  | https://security-tracker.debian.org/tracker/CVE-2026-128129 
                python-aiohttp | CVE-2026-128124  | https://security-tracker.debian.org/tracker/CVE-2026-128124 
                python-aiohttp | CVE-2026-128125  | https://security-tracker.debian.org/tracker/CVE-2026-128125 
                python-aiohttp | CVE-2026-111749  | https://security-tracker.debian.org/tracker/CVE-2026-111749 
                python-aiohttp | CVE-2026-111750  | https://security-tracker.debian.org/tracker/CVE-2026-111750 
                python-aiohttp | CVE-2026-111748  | https://security-tracker.debian.org/tracker/CVE-2026-111748 
                python-aiohttp | CVE-2026-123817  | https://security-tracker.debian.org/tracker/CVE-2026-123817 
                python-aiohttp | CVE-2026-34993   | https://security-tracker.debian.org/tracker/CVE-2026-34993  
                python-aiohttp | CVE-2026-50269   | https://security-tracker.debian.org/tracker/CVE-2026-50269  
               python-asyncssh | CVE-2026-45309   | https://security-tracker.debian.org/tracker/CVE-2026-45309  
                 python-dotenv | CVE-2026-28684   | https://security-tracker.debian.org/tracker/CVE-2026-28684  
                  python-ecdsa | CVE-2026-33936   | https://security-tracker.debian.org/tracker/CVE-2026-33936  
               python-httplib2 | CVE-2026-59939   | https://security-tracker.debian.org/tracker/CVE-2026-59939  
                   python-lxml | CVE-2026-41066   | https://security-tracker.debian.org/tracker/CVE-2026-41066  
              python-multipart | CVE-2026-53538   | https://security-tracker.debian.org/tracker/CVE-2026-53538  
              python-multipart | CVE-2026-53540   | https://security-tracker.debian.org/tracker/CVE-2026-53540  
              python-multipart | CVE-2026-53539   | https://security-tracker.debian.org/tracker/CVE-2026-53539  
              python-multipart | CVE-2026-53537   | https://security-tracker.debian.org/tracker/CVE-2026-53537  
              python-multipart | CVE-2026-40347   | https://security-tracker.debian.org/tracker/CVE-2026-40347  
                 python-pillow | CVE-2026-96778   | https://security-tracker.debian.org/tracker/CVE-2026-96778  
                 python-pillow | CVE-2026-54059   | https://security-tracker.debian.org/tracker/CVE-2026-54059  
                 python-pillow | CVE-2026-54058   | https://security-tracker.debian.org/tracker/CVE-2026-54058  
                 python-pillow | CVE-2026-54060   | https://security-tracker.debian.org/tracker/CVE-2026-54060  
                 python-pillow | CVE-2026-96640   | https://security-tracker.debian.org/tracker/CVE-2026-96640  
                 python-pillow | CVE-2026-96642   | https://security-tracker.debian.org/tracker/CVE-2026-96642  
                 python-pillow | CVE-2026-96637   | https://security-tracker.debian.org/tracker/CVE-2026-96637  
                 python-pillow | CVE-2026-96643   | https://security-tracker.debian.org/tracker/CVE-2026-96643  
                 python-pillow | CVE-2026-96644   | https://security-tracker.debian.org/tracker/CVE-2026-96644  
                 python-pillow | CVE-2026-96638   | https://security-tracker.debian.org/tracker/CVE-2026-96638  
                 python-pillow | CVE-2026-96641   | https://security-tracker.debian.org/tracker/CVE-2026-96641  
                 python-pillow | CVE-2026-96639   | https://security-tracker.debian.org/tracker/CVE-2026-96639  
                 python-pillow | CVE-2026-96636   | https://security-tracker.debian.org/tracker/CVE-2026-96636  
                 python-pillow | CVE-2026-112895  | https://security-tracker.debian.org/tracker/CVE-2026-112895 
                 python-pillow | CVE-2026-112898  | https://security-tracker.debian.org/tracker/CVE-2026-112898 
                 python-pillow | CVE-2026-112899  | https://security-tracker.debian.org/tracker/CVE-2026-112899 
                 python-pillow | CVE-2026-112896  | https://security-tracker.debian.org/tracker/CVE-2026-112896 
                 python-pillow | CVE-2026-112897  | https://security-tracker.debian.org/tracker/CVE-2026-112897 
                 python-pillow | CVE-2026-112894  | https://security-tracker.debian.org/tracker/CVE-2026-112894 
                 python-pillow | CVE-2026-112891  | https://security-tracker.debian.org/tracker/CVE-2026-112891 
                 python-pillow | CVE-2026-112893  | https://security-tracker.debian.org/tracker/CVE-2026-112893 
                 python-pillow | CVE-2026-112892  | https://security-tracker.debian.org/tracker/CVE-2026-112892 
                 python-pillow | CVE-2026-112400  | https://security-tracker.debian.org/tracker/CVE-2026-112400 
                 python-pillow | CVE-2026-112403  | https://security-tracker.debian.org/tracker/CVE-2026-112403 
                 python-pillow | CVE-2026-112401  | https://security-tracker.debian.org/tracker/CVE-2026-112401 
                 python-pillow | CVE-2026-112406  | https://security-tracker.debian.org/tracker/CVE-2026-112406 
                 python-pillow | CVE-2026-112405  | https://security-tracker.debian.org/tracker/CVE-2026-112405 
                 python-pillow | CVE-2026-112404  | https://security-tracker.debian.org/tracker/CVE-2026-112404 
                 python-pillow | CVE-2026-112402  | https://security-tracker.debian.org/tracker/CVE-2026-112402 
                 python-pillow | CVE-2026-55379   | https://security-tracker.debian.org/tracker/CVE-2026-55379  
                 python-pillow | CVE-2026-55380   | https://security-tracker.debian.org/tracker/CVE-2026-55380  
                 python-pillow | CVE-2026-112390  | https://security-tracker.debian.org/tracker/CVE-2026-112390 
                 python-pillow | CVE-2026-112397  | https://security-tracker.debian.org/tracker/CVE-2026-112397 
                 python-pillow | CVE-2026-112392  | https://security-tracker.debian.org/tracker/CVE-2026-112392 
                 python-pillow | CVE-2026-112393  | https://security-tracker.debian.org/tracker/CVE-2026-112393 
                 python-pillow | CVE-2026-112399  | https://security-tracker.debian.org/tracker/CVE-2026-112399 
                 python-pillow | CVE-2026-112394  | https://security-tracker.debian.org/tracker/CVE-2026-112394 
                 python-pillow | CVE-2026-112391  | https://security-tracker.debian.org/tracker/CVE-2026-112391 
                 python-pillow | CVE-2026-112395  | https://security-tracker.debian.org/tracker/CVE-2026-112395 
                 python-pillow | CVE-2026-112396  | https://security-tracker.debian.org/tracker/CVE-2026-112396 
                 python-pillow | CVE-2026-112398  | https://security-tracker.debian.org/tracker/CVE-2026-112398 
                 python-pillow | CVE-2026-59199   | https://security-tracker.debian.org/tracker/CVE-2026-59199  
                 python-pillow | CVE-2026-59198   | https://security-tracker.debian.org/tracker/CVE-2026-59198  
                 python-pillow | CVE-2026-59197   | https://security-tracker.debian.org/tracker/CVE-2026-59197  
                 python-pillow | CVE-2026-40192   | https://security-tracker.debian.org/tracker/CVE-2026-40192  
                 python-pillow | CVE-2026-112902  | https://security-tracker.debian.org/tracker/CVE-2026-112902 
                 python-pillow | CVE-2026-112901  | https://security-tracker.debian.org/tracker/CVE-2026-112901 
                 python-pillow | CVE-2026-112900  | https://security-tracker.debian.org/tracker/CVE-2026-112900 
                 python-pillow | CVE-2026-55798   | https://security-tracker.debian.org/tracker/CVE-2026-55798  
                 python-pillow | CVE-2026-42311   | https://security-tracker.debian.org/tracker/CVE-2026-42311  
                 python-pillow | CVE-2026-42310   | https://security-tracker.debian.org/tracker/CVE-2026-42310  
                 python-pillow | CVE-2026-42309   | https://security-tracker.debian.org/tracker/CVE-2026-42309  
                 python-pillow | CVE-2026-42308   | https://security-tracker.debian.org/tracker/CVE-2026-42308  
                 python-pillow | CVE-2026-114501  | https://security-tracker.debian.org/tracker/CVE-2026-114501 
                 python-pillow | CVE-2026-25990   | https://security-tracker.debian.org/tracker/CVE-2026-25990  
                 python-pillow | CVE-2026-59200   | https://security-tracker.debian.org/tracker/CVE-2026-59200  
                 python-pillow | CVE-2026-59203   | https://security-tracker.debian.org/tracker/CVE-2026-59203  
                 python-pillow | CVE-2026-59205   | https://security-tracker.debian.org/tracker/CVE-2026-59205  
                 python-pillow | CVE-2026-59204   | https://security-tracker.debian.org/tracker/CVE-2026-59204  
                     python-py | CVE-2022-42969   | https://security-tracker.debian.org/tracker/CVE-2022-42969  
                  python-pyjwt | CVE-2026-102275  | https://security-tracker.debian.org/tracker/CVE-2026-102275 
                  python-pyjwt | CVE-2026-102271  | https://security-tracker.debian.org/tracker/CVE-2026-102271 
                  python-pyjwt | CVE-2026-102274  | https://security-tracker.debian.org/tracker/CVE-2026-102274 
                  python-pyjwt | CVE-2026-102269  | https://security-tracker.debian.org/tracker/CVE-2026-102269 
                  python-pyjwt | CVE-2026-102268  | https://security-tracker.debian.org/tracker/CVE-2026-102268 
                  python-pyjwt | CVE-2026-102267  | https://security-tracker.debian.org/tracker/CVE-2026-102267 
                  python-pyjwt | CVE-2026-102270  | https://security-tracker.debian.org/tracker/CVE-2026-102270 
                  python-pyjwt | CVE-2026-48522   | https://security-tracker.debian.org/tracker/CVE-2026-48522  
                  python-pyjwt | CVE-2026-48524   | https://security-tracker.debian.org/tracker/CVE-2026-48524  
                  python-pyjwt | CVE-2026-48526   | https://security-tracker.debian.org/tracker/CVE-2026-48526  
                  python-pyjwt | CVE-2026-48525   | https://security-tracker.debian.org/tracker/CVE-2026-48525  
                  python-pyjwt | CVE-2026-48523   | https://security-tracker.debian.org/tracker/CVE-2026-48523  
                  python-pyjwt | CVE-2026-103001  | https://security-tracker.debian.org/tracker/CVE-2026-103001 
                  python-pyjwt | CVE-2026-101917  | https://security-tracker.debian.org/tracker/CVE-2026-101917 
                  python-pyjwt | CVE-2026-101918  | https://security-tracker.debian.org/tracker/CVE-2026-101918 
              python-starlette | CVE-2026-54282   | https://security-tracker.debian.org/tracker/CVE-2026-54282  
              python-starlette | CVE-2026-54283   | https://security-tracker.debian.org/tracker/CVE-2026-54283  
                python-urllib3 | CVE-2026-97688   | https://security-tracker.debian.org/tracker/CVE-2026-97688  
                python-urllib3 | CVE-2026-97689   | https://security-tracker.debian.org/tracker/CVE-2026-97689  
                python-urllib3 | CVE-2026-97687   | https://security-tracker.debian.org/tracker/CVE-2026-97687  
                          qemu | CVE-2021-20255   | https://security-tracker.debian.org/tracker/CVE-2021-20255  
                          qemu | CVE-2023-1386    | https://security-tracker.debian.org/tracker/CVE-2023-1386   
                        ranger | CVE-2024-55532   | https://security-tracker.debian.org/tracker/CVE-2024-55532  
                        ranger | CVE-2025-59059   | https://security-tracker.debian.org/tracker/CVE-2025-59059  
                        ranger | CVE-2025-59060   | https://security-tracker.debian.org/tracker/CVE-2025-59060  
                        ranger | CVE-2026-65948   | https://security-tracker.debian.org/tracker/CVE-2026-65948  
                        ranger | CVE-2026-65945   | https://security-tracker.debian.org/tracker/CVE-2026-65945  
                        ranger | CVE-2026-65942   | https://security-tracker.debian.org/tracker/CVE-2026-65942  
                        ranger | CVE-2026-28672   | https://security-tracker.debian.org/tracker/CVE-2026-28672  
                        ranger | CVE-2026-42537   | https://security-tracker.debian.org/tracker/CVE-2026-42537  
                        ranger | CVE-2026-40920   | https://security-tracker.debian.org/tracker/CVE-2026-40920  
                        ranger | CVE-2026-55799   | https://security-tracker.debian.org/tracker/CVE-2026-55799  
                        ranger | CVE-2026-55814   | https://security-tracker.debian.org/tracker/CVE-2026-55814  
                        ranger | CVE-2026-44416   | https://security-tracker.debian.org/tracker/CVE-2026-44416  
                        ranger | CVE-2026-32227   | https://security-tracker.debian.org/tracker/CVE-2026-32227  
                       rsyslog | CVE-2026-129837  | https://security-tracker.debian.org/tracker/CVE-2026-129837 
                        samba4 | CVE-2011-2411    | https://security-tracker.debian.org/tracker/CVE-2011-2411   
                           sdl | CVE-2019-7575    | https://security-tracker.debian.org/tracker/CVE-2019-7575   
                           sdl | CVE-2019-7573    | https://security-tracker.debian.org/tracker/CVE-2019-7573   
                           sdl | CVE-2019-7574    | https://security-tracker.debian.org/tracker/CVE-2019-7574   
                           sdl | CVE-2019-7576    | https://security-tracker.debian.org/tracker/CVE-2019-7576   
                           sdl | CVE-2019-7578    | https://security-tracker.debian.org/tracker/CVE-2019-7578   
                           sdl | CVE-2019-7572    | https://security-tracker.debian.org/tracker/CVE-2019-7572   
                           sdl | CVE-2019-7577    | https://security-tracker.debian.org/tracker/CVE-2019-7577   
                           sdl | CVE-2019-7637    | https://security-tracker.debian.org/tracker/CVE-2019-7637   
                           sdl | CVE-2019-7636    | https://security-tracker.debian.org/tracker/CVE-2019-7636   
                           sdl | CVE-2019-7635    | https://security-tracker.debian.org/tracker/CVE-2019-7635   
                           sdl | CVE-2019-7638    | https://security-tracker.debian.org/tracker/CVE-2019-7638   
                           sdl | CVE-2019-14906   | https://security-tracker.debian.org/tracker/CVE-2019-14906  
                           sdl | CVE-2019-13616   | https://security-tracker.debian.org/tracker/CVE-2019-13616  
                    sdl2_image | CVE-2026-35444   | https://security-tracker.debian.org/tracker/CVE-2026-35444  
                     sdl_image | CVE-2026-35444   | https://security-tracker.debian.org/tracker/CVE-2026-35444  
                         smack | CVE-2014-0364    | https://security-tracker.debian.org/tracker/CVE-2014-0364   
                         smack | CVE-2014-0363    | https://security-tracker.debian.org/tracker/CVE-2014-0363   
                         smack | CVE-2016-10027   | https://security-tracker.debian.org/tracker/CVE-2016-10027  
                        sqlite | CVE-2026-119379  | https://security-tracker.debian.org/tracker/CVE-2026-119379 
                        sqlite | CVE-2026-119377  | https://security-tracker.debian.org/tracker/CVE-2026-119377 
                        sqlite | CVE-2026-119376  | https://security-tracker.debian.org/tracker/CVE-2026-119376 
                        sqlite | CVE-2026-119371  | https://security-tracker.debian.org/tracker/CVE-2026-119371 
                        sqlite | CVE-2026-119373  | https://security-tracker.debian.org/tracker/CVE-2026-119373 
                        sqlite | CVE-2026-119375  | https://security-tracker.debian.org/tracker/CVE-2026-119375 
                        sqlite | CVE-2026-119378  | https://security-tracker.debian.org/tracker/CVE-2026-119378 
                        sqlite | CVE-2026-119374  | https://security-tracker.debian.org/tracker/CVE-2026-119374 
                        sqlite | CVE-2026-119372  | https://security-tracker.debian.org/tracker/CVE-2026-119372 
                        sqlite | CVE-2026-119591  | https://security-tracker.debian.org/tracker/CVE-2026-119591 
                        sqlite | CVE-2026-119586  | https://security-tracker.debian.org/tracker/CVE-2026-119586 
                    strongswan | CVE-2026-78132   | https://security-tracker.debian.org/tracker/CVE-2026-78132  
                    strongswan | CVE-2026-78126   | https://security-tracker.debian.org/tracker/CVE-2026-78126  
                    strongswan | CVE-2026-78131   | https://security-tracker.debian.org/tracker/CVE-2026-78131  
                    strongswan | CVE-2026-78133   | https://security-tracker.debian.org/tracker/CVE-2026-78133  
                    strongswan | CVE-2026-78123   | https://security-tracker.debian.org/tracker/CVE-2026-78123  
                    strongswan | CVE-2026-78135   | https://security-tracker.debian.org/tracker/CVE-2026-78135  
                    strongswan | CVE-2026-78134   | https://security-tracker.debian.org/tracker/CVE-2026-78134  
                    strongswan | CVE-2026-78124   | https://security-tracker.debian.org/tracker/CVE-2026-78124  
                    strongswan | CVE-2026-78127   | https://security-tracker.debian.org/tracker/CVE-2026-78127  
                    strongswan | CVE-2026-78130   | https://security-tracker.debian.org/tracker/CVE-2026-78130  
                    strongswan | CVE-2026-78129   | https://security-tracker.debian.org/tracker/CVE-2026-78129  
                     syslog-ng | CVE-2022-38725   | https://security-tracker.debian.org/tracker/CVE-2022-38725  
                       systemd | CVE-2026-40223   | https://security-tracker.debian.org/tracker/CVE-2026-40223  
                           tar | CVE-2026-18508   | https://security-tracker.debian.org/tracker/CVE-2026-18508  
                           tar | CVE-2026-18477   | https://security-tracker.debian.org/tracker/CVE-2026-18477  
                   timescaledb | CVE-2026-70633   | https://security-tracker.debian.org/tracker/CVE-2026-70633  
                   timescaledb | CVE-2026-70635   | https://security-tracker.debian.org/tracker/CVE-2026-70635  
                   timescaledb | CVE-2026-70634   | https://security-tracker.debian.org/tracker/CVE-2026-70634  
                     tinyproxy | CVE-2026-31842   | https://security-tracker.debian.org/tracker/CVE-2026-31842  
                           tor | CVE-2017-16541   | https://security-tracker.debian.org/tracker/CVE-2017-16541  
                           upx | CVE-2023-23456   | https://security-tracker.debian.org/tracker/CVE-2023-23456  
                           upx | CVE-2023-23457   | https://security-tracker.debian.org/tracker/CVE-2023-23457  
                           upx | CVE-2024-3209    | https://security-tracker.debian.org/tracker/CVE-2024-3209   
                           upx | CVE-2025-2849    | https://security-tracker.debian.org/tracker/CVE-2025-2849   
                    util-linux | CVE-2026-13595   | https://security-tracker.debian.org/tracker/CVE-2026-13595  
               util-linux-libs | CVE-2026-13595   | https://security-tracker.debian.org/tracker/CVE-2026-13595  
                          wget | CVE-2026-58472   | https://security-tracker.debian.org/tracker/CVE-2026-58472  
                         wget2 | CVE-2026-1858    | https://security-tracker.debian.org/tracker/CVE-2026-1858   
                           xen | CVE-2014-3672    | https://security-tracker.debian.org/tracker/CVE-2014-3672   
                           xen | CVE-2015-7504    | https://security-tracker.debian.org/tracker/CVE-2015-7504   
                           xen | CVE-2016-9383    | https://security-tracker.debian.org/tracker/CVE-2016-9383   
                           xen | CVE-2016-9380    | https://security-tracker.debian.org/tracker/CVE-2016-9380   
                           xen | CVE-2016-9386    | https://security-tracker.debian.org/tracker/CVE-2016-9386   
                           xen | CVE-2016-9379    | https://security-tracker.debian.org/tracker/CVE-2016-9379   
                           xen | CVE-2017-12134   | https://security-tracker.debian.org/tracker/CVE-2017-12134  
                           xen | CVE-2017-12137   | https://security-tracker.debian.org/tracker/CVE-2017-12137  
                           xen | CVE-2017-12135   | https://security-tracker.debian.org/tracker/CVE-2017-12135  
                           xen | CVE-2018-5244    | https://security-tracker.debian.org/tracker/CVE-2018-5244   
                           xen | CVE-2021-28696   | https://security-tracker.debian.org/tracker/CVE-2021-28696  
                           xen | CVE-2021-28695   | https://security-tracker.debian.org/tracker/CVE-2021-28695  
                           xen | CVE-2021-28698   | https://security-tracker.debian.org/tracker/CVE-2021-28698  
                           xen | CVE-2021-28699   | https://security-tracker.debian.org/tracker/CVE-2021-28699  
                           xen | CVE-2021-28694   | https://security-tracker.debian.org/tracker/CVE-2021-28694  
                           xen | CVE-2021-28692   | https://security-tracker.debian.org/tracker/CVE-2021-28692  
                           xen | CVE-2021-28700   | https://security-tracker.debian.org/tracker/CVE-2021-28700  
                           xen | CVE-2021-28701   | https://security-tracker.debian.org/tracker/CVE-2021-28701  
                           xen | CVE-2021-28703   | https://security-tracker.debian.org/tracker/CVE-2021-28703  
                           xen | CVE-2021-26313   | https://security-tracker.debian.org/tracker/CVE-2021-26313  
                           xen | CVE-2021-26314   | https://security-tracker.debian.org/tracker/CVE-2021-26314  
                           xen | CVE-2022-26363   | https://security-tracker.debian.org/tracker/CVE-2022-26363  
                           xen | CVE-2022-26364   | https://security-tracker.debian.org/tracker/CVE-2022-26364  
                           xen | CVE-2022-26362   | https://security-tracker.debian.org/tracker/CVE-2022-26362  
                           xen | CVE-2022-23033   | https://security-tracker.debian.org/tracker/CVE-2022-23033  
                           xen | CVE-2022-23035   | https://security-tracker.debian.org/tracker/CVE-2022-23035  
                           xen | CVE-2022-21125   | https://security-tracker.debian.org/tracker/CVE-2022-21125  
                           xen | CVE-2022-21166   | https://security-tracker.debian.org/tracker/CVE-2022-21166  
                           xen | CVE-2022-21123   | https://security-tracker.debian.org/tracker/CVE-2022-21123  
                           xen | CVE-2022-21127   | https://security-tracker.debian.org/tracker/CVE-2022-21127  
                           xen | CVE-2022-42332   | https://security-tracker.debian.org/tracker/CVE-2022-42332  
                           xen | CVE-2022-42324   | https://security-tracker.debian.org/tracker/CVE-2022-42324  
                           xen | CVE-2022-42319   | https://security-tracker.debian.org/tracker/CVE-2022-42319  
                           xen | CVE-2022-42325   | https://security-tracker.debian.org/tracker/CVE-2022-42325  
                           xen | CVE-2022-42326   | https://security-tracker.debian.org/tracker/CVE-2022-42326  
                           xen | CVE-2022-33747   | https://security-tracker.debian.org/tracker/CVE-2022-33747  
                           xen | CVE-2022-33745   | https://security-tracker.debian.org/tracker/CVE-2022-33745  
                           xen | CVE-2022-33748   | https://security-tracker.debian.org/tracker/CVE-2022-33748  
                           xen | CVE-2023-46839   | https://security-tracker.debian.org/tracker/CVE-2023-46839  
                           xen | CVE-2023-46842   | https://security-tracker.debian.org/tracker/CVE-2023-46842  
                           xen | CVE-2023-46836   | https://security-tracker.debian.org/tracker/CVE-2023-46836  
                           xen | CVE-2023-46840   | https://security-tracker.debian.org/tracker/CVE-2023-46840  
                           xen | CVE-2023-46841   | https://security-tracker.debian.org/tracker/CVE-2023-46841  
                           xen | CVE-2023-46835   | https://security-tracker.debian.org/tracker/CVE-2023-46835  
                           xen | CVE-2023-34325   | https://security-tracker.debian.org/tracker/CVE-2023-34325  
                           xen | CVE-2023-34320   | https://security-tracker.debian.org/tracker/CVE-2023-34320  
                           xen | CVE-2023-34319   | https://security-tracker.debian.org/tracker/CVE-2023-34319  
                           xen | CVE-2023-34326   | https://security-tracker.debian.org/tracker/CVE-2023-34326  
                           xen | CVE-2023-34327   | https://security-tracker.debian.org/tracker/CVE-2023-34327  
                           xen | CVE-2024-31143   | https://security-tracker.debian.org/tracker/CVE-2024-31143  
                           xen | CVE-2024-31145   | https://security-tracker.debian.org/tracker/CVE-2024-31145  
                           xen | CVE-2024-45817   | https://security-tracker.debian.org/tracker/CVE-2024-45817  
                           xen | CVE-2024-45819   | https://security-tracker.debian.org/tracker/CVE-2024-45819  
                           xen | CVE-2025-27465   | https://security-tracker.debian.org/tracker/CVE-2025-27465  
                           xen | CVE-2025-58147   | https://security-tracker.debian.org/tracker/CVE-2025-58147  
                           xen | CVE-2025-58148   | https://security-tracker.debian.org/tracker/CVE-2025-58148  
                           xen | CVE-2025-58149   | https://security-tracker.debian.org/tracker/CVE-2025-58149  
                           xen | CVE-2025-1713    | https://security-tracker.debian.org/tracker/CVE-2025-1713   
                           xen | CVE-2026-23555   | https://security-tracker.debian.org/tracker/CVE-2026-23555  
                           xen | CVE-2026-23554   | https://security-tracker.debian.org/tracker/CVE-2026-23554  
                           xen | CVE-2026-23558   | https://security-tracker.debian.org/tracker/CVE-2026-23558  
                           xen | CVE-2026-23553   | https://security-tracker.debian.org/tracker/CVE-2026-23553  
                           xen | CVE-2026-23557   | https://security-tracker.debian.org/tracker/CVE-2026-23557  
           xserver_xorg-server | CVE-2023-5574    | https://security-tracker.debian.org/tracker/CVE-2023-5574   
           xserver_xorg-server | CVE-2026-56000   | https://security-tracker.debian.org/tracker/CVE-2026-56000  
           xserver_xorg-server | CVE-2026-55999   | https://security-tracker.debian.org/tracker/CVE-2026-55999  
                          yajl | CVE-2023-33460   | https://security-tracker.debian.org/tracker/CVE-2023-33460  
                          yasm | CVE-2021-33464   | https://security-tracker.debian.org/tracker/CVE-2021-33464  
                          yasm | CVE-2021-33467   | https://security-tracker.debian.org/tracker/CVE-2021-33467  
                          yasm | CVE-2021-33455   | https://security-tracker.debian.org/tracker/CVE-2021-33455  
                          yasm | CVE-2021-33458   | https://security-tracker.debian.org/tracker/CVE-2021-33458  
                          yasm | CVE-2021-33461   | https://security-tracker.debian.org/tracker/CVE-2021-33461  
                          yasm | CVE-2021-33457   | https://security-tracker.debian.org/tracker/CVE-2021-33457  
                          yasm | CVE-2021-33465   | https://security-tracker.debian.org/tracker/CVE-2021-33465  
                          yasm | CVE-2021-33460   | https://security-tracker.debian.org/tracker/CVE-2021-33460  
                          yasm | CVE-2021-33462   | https://security-tracker.debian.org/tracker/CVE-2021-33462  
                          yasm | CVE-2021-33463   | https://security-tracker.debian.org/tracker/CVE-2021-33463  
                          yasm | CVE-2021-33466   | https://security-tracker.debian.org/tracker/CVE-2021-33466  
                          yasm | CVE-2021-33468   | https://security-tracker.debian.org/tracker/CVE-2021-33468  
                          yasm | CVE-2021-33456   | https://security-tracker.debian.org/tracker/CVE-2021-33456  
                          yasm | CVE-2021-33459   | https://security-tracker.debian.org/tracker/CVE-2021-33459  
                          yasm | CVE-2023-51258   | https://security-tracker.debian.org/tracker/CVE-2023-51258  
                          yasm | CVE-2023-31973   | https://security-tracker.debian.org/tracker/CVE-2023-31973  
                          yasm | CVE-2023-31974   | https://security-tracker.debian.org/tracker/CVE-2023-31974  
                          yasm | CVE-2023-31972   | https://security-tracker.debian.org/tracker/CVE-2023-31972  

CVEs for the '2025.02.x' branch
-------------------------------

             name              |       CVE        |                             link                            
-------------------------------+------------------+--------------------------------------------------------------
                         argus | CVE-2011-3332    | https://security-tracker.debian.org/tracker/CVE-2011-3332   
                         asn1c | CVE-2017-12966   | https://security-tracker.debian.org/tracker/CVE-2017-12966  
                         asn1c | CVE-2020-23911   | https://security-tracker.debian.org/tracker/CVE-2020-23911  
                         asn1c | CVE-2020-23910   | https://security-tracker.debian.org/tracker/CVE-2020-23910  
                        assimp | CVE-2025-11275   | https://security-tracker.debian.org/tracker/CVE-2025-11275  
                        assimp | CVE-2025-11277   | https://security-tracker.debian.org/tracker/CVE-2025-11277  
                        assimp | CVE-2025-11274   | https://security-tracker.debian.org/tracker/CVE-2025-11274  
                        assimp | CVE-2025-15538   | https://security-tracker.debian.org/tracker/CVE-2025-15538  
                         avahi | CVE-2025-59529   | https://security-tracker.debian.org/tracker/CVE-2025-59529  
                    berkeleydb | CVE-2017-3610    | https://security-tracker.debian.org/tracker/CVE-2017-3610   
                    berkeleydb | CVE-2017-3616    | https://security-tracker.debian.org/tracker/CVE-2017-3616   
                    berkeleydb | CVE-2017-3608    | https://security-tracker.debian.org/tracker/CVE-2017-3608   
                    berkeleydb | CVE-2017-3604    | https://security-tracker.debian.org/tracker/CVE-2017-3604   
                    berkeleydb | CVE-2017-3614    | https://security-tracker.debian.org/tracker/CVE-2017-3614   
                    berkeleydb | CVE-2017-3617    | https://security-tracker.debian.org/tracker/CVE-2017-3617   
                    berkeleydb | CVE-2017-3606    | https://security-tracker.debian.org/tracker/CVE-2017-3606   
                    berkeleydb | CVE-2017-3607    | https://security-tracker.debian.org/tracker/CVE-2017-3607   
                    berkeleydb | CVE-2017-3609    | https://security-tracker.debian.org/tracker/CVE-2017-3609   
                    berkeleydb | CVE-2017-3611    | https://security-tracker.debian.org/tracker/CVE-2017-3611   
                    berkeleydb | CVE-2017-3613    | https://security-tracker.debian.org/tracker/CVE-2017-3613   
                    berkeleydb | CVE-2017-3605    | https://security-tracker.debian.org/tracker/CVE-2017-3605   
                    berkeleydb | CVE-2017-3612    | https://security-tracker.debian.org/tracker/CVE-2017-3612   
                    berkeleydb | CVE-2017-3615    | https://security-tracker.debian.org/tracker/CVE-2017-3615   
                    berkeleydb | CVE-2019-2708    | https://security-tracker.debian.org/tracker/CVE-2019-2708   
                    berkeleydb | CVE-2020-2981    | https://security-tracker.debian.org/tracker/CVE-2020-2981   
                      binutils | CVE-2025-5245    | https://security-tracker.debian.org/tracker/CVE-2025-5245   
                      binutils | CVE-2025-5244    | https://security-tracker.debian.org/tracker/CVE-2025-5244   
                      binutils | CVE-2025-0840    | https://security-tracker.debian.org/tracker/CVE-2025-0840   
                      binutils | CVE-2025-69649   | https://security-tracker.debian.org/tracker/CVE-2025-69649  
                      binutils | CVE-2025-69647   | https://security-tracker.debian.org/tracker/CVE-2025-69647  
                      binutils | CVE-2025-69648   | https://security-tracker.debian.org/tracker/CVE-2025-69648  
                      binutils | CVE-2025-69651   | https://security-tracker.debian.org/tracker/CVE-2025-69651  
                      binutils | CVE-2025-69652   | https://security-tracker.debian.org/tracker/CVE-2025-69652  
                      binutils | CVE-2025-69650   | https://security-tracker.debian.org/tracker/CVE-2025-69650  
                      binutils | CVE-2025-69644   | https://security-tracker.debian.org/tracker/CVE-2025-69644  
                      binutils | CVE-2026-6846    | https://security-tracker.debian.org/tracker/CVE-2026-6846   
           binutils-bare-metal | CVE-2025-8225    | https://security-tracker.debian.org/tracker/CVE-2025-8225   
           binutils-bare-metal | CVE-2025-8224    | https://security-tracker.debian.org/tracker/CVE-2025-8224   
           binutils-bare-metal | CVE-2025-5245    | https://security-tracker.debian.org/tracker/CVE-2025-5245   
           binutils-bare-metal | CVE-2025-5244    | https://security-tracker.debian.org/tracker/CVE-2025-5244   
           binutils-bare-metal | CVE-2025-1153    | https://security-tracker.debian.org/tracker/CVE-2025-1153   
           binutils-bare-metal | CVE-2025-3198    | https://security-tracker.debian.org/tracker/CVE-2025-3198   
           binutils-bare-metal | CVE-2025-69646   | https://security-tracker.debian.org/tracker/CVE-2025-69646  
           binutils-bare-metal | CVE-2025-69649   | https://security-tracker.debian.org/tracker/CVE-2025-69649  
           binutils-bare-metal | CVE-2025-69647   | https://security-tracker.debian.org/tracker/CVE-2025-69647  
           binutils-bare-metal | CVE-2025-69645   | https://security-tracker.debian.org/tracker/CVE-2025-69645  
           binutils-bare-metal | CVE-2025-69648   | https://security-tracker.debian.org/tracker/CVE-2025-69648  
           binutils-bare-metal | CVE-2025-69651   | https://security-tracker.debian.org/tracker/CVE-2025-69651  
           binutils-bare-metal | CVE-2025-69652   | https://security-tracker.debian.org/tracker/CVE-2025-69652  
           binutils-bare-metal | CVE-2025-69650   | https://security-tracker.debian.org/tracker/CVE-2025-69650  
           binutils-bare-metal | CVE-2025-69644   | https://security-tracker.debian.org/tracker/CVE-2025-69644  
           binutils-bare-metal | CVE-2026-6846    | https://security-tracker.debian.org/tracker/CVE-2026-6846   
                         bison | CVE-2026-56390   | https://security-tracker.debian.org/tracker/CVE-2026-56390  
                         bison | CVE-2026-56389   | https://security-tracker.debian.org/tracker/CVE-2026-56389  
                       bitcoin | CVE-2012-4682    | https://security-tracker.debian.org/tracker/CVE-2012-4682   
                       bitcoin | CVE-2012-4683    | https://security-tracker.debian.org/tracker/CVE-2012-4683   
                       bitcoin | CVE-2012-1909    | https://security-tracker.debian.org/tracker/CVE-2012-1909   
                       bitcoin | CVE-2013-2293    | https://security-tracker.debian.org/tracker/CVE-2013-2293   
                       bitcoin | CVE-2013-2272    | https://security-tracker.debian.org/tracker/CVE-2013-2272   
                       bitcoin | CVE-2013-2273    | https://security-tracker.debian.org/tracker/CVE-2013-2273   
                       bitcoin | CVE-2013-2292    | https://security-tracker.debian.org/tracker/CVE-2013-2292   
                       bitcoin | CVE-2013-3220    | https://security-tracker.debian.org/tracker/CVE-2013-3220   
                       bitcoin | CVE-2025-54605   | https://security-tracker.debian.org/tracker/CVE-2025-54605  
                       bitcoin | CVE-2025-54604   | https://security-tracker.debian.org/tracker/CVE-2025-54604  
                         botan | CVE-2026-44378   | https://security-tracker.debian.org/tracker/CVE-2026-44378  
                      bpftrace | CVE-2024-2313    | https://security-tracker.debian.org/tracker/CVE-2024-2313   
                        bwm-ng | CVE-2023-26129   | https://security-tracker.debian.org/tracker/CVE-2023-26129  
                      civetweb | CVE-2026-5789    | https://security-tracker.debian.org/tracker/CVE-2026-5789   
                         cjson | CVE-2026-67216   | https://security-tracker.debian.org/tracker/CVE-2026-67216  
                         cjson | CVE-2026-67217   | https://security-tracker.debian.org/tracker/CVE-2026-67217  
                         cjson | CVE-2026-67215   | https://security-tracker.debian.org/tracker/CVE-2026-67215  
                         cjson | CVE-2026-16554   | https://security-tracker.debian.org/tracker/CVE-2026-16554  
                     coreutils | CVE-2016-2781    | https://security-tracker.debian.org/tracker/CVE-2016-2781   
                     coreutils | CVE-2026-56391   | https://security-tracker.debian.org/tracker/CVE-2026-56391  
                          cpio | CVE-2010-4226    | https://security-tracker.debian.org/tracker/CVE-2010-4226   
               cryptodev-linux | CVE-2026-28529   | https://security-tracker.debian.org/tracker/CVE-2026-28529  
                      cryptopp | CVE-2023-50981   | https://security-tracker.debian.org/tracker/CVE-2023-50981  
                      cryptopp | CVE-2023-50979   | https://security-tracker.debian.org/tracker/CVE-2023-50979  
                      cryptopp | CVE-2023-50980   | https://security-tracker.debian.org/tracker/CVE-2023-50980  
                          cups | CVE-2026-107885  | https://security-tracker.debian.org/tracker/CVE-2026-107885 
                        dhcpcd | CVE-2026-56113   | https://security-tracker.debian.org/tracker/CVE-2026-56113  
                        dhcpcd | CVE-2026-56114   | https://security-tracker.debian.org/tracker/CVE-2026-56114  
                        dhcpcd | CVE-2026-56116   | https://security-tracker.debian.org/tracker/CVE-2026-56116  
                        dhcpcd | CVE-2026-56117   | https://security-tracker.debian.org/tracker/CVE-2026-56117  
                        docker | CVE-2014-0048    | https://security-tracker.debian.org/tracker/CVE-2014-0048   
                        docker | CVE-2014-8179    | https://security-tracker.debian.org/tracker/CVE-2014-8179   
                        docker | CVE-2014-8178    | https://security-tracker.debian.org/tracker/CVE-2014-8178   
                        docker | CVE-2015-3627    | https://security-tracker.debian.org/tracker/CVE-2015-3627   
                        docker | CVE-2015-3630    | https://security-tracker.debian.org/tracker/CVE-2015-3630   
                        docker | CVE-2015-3631    | https://security-tracker.debian.org/tracker/CVE-2015-3631   
                        docker | CVE-2015-1843    | https://security-tracker.debian.org/tracker/CVE-2015-1843   
                        docker | CVE-2016-3697    | https://security-tracker.debian.org/tracker/CVE-2016-3697   
                        docker | CVE-2017-14992   | https://security-tracker.debian.org/tracker/CVE-2017-14992  
                        docker | CVE-2019-13509   | https://security-tracker.debian.org/tracker/CVE-2019-13509  
                        docker | CVE-2019-15752   | https://security-tracker.debian.org/tracker/CVE-2019-15752  
                        docker | CVE-2019-5736    | https://security-tracker.debian.org/tracker/CVE-2019-5736   
                        docker | CVE-2019-16884   | https://security-tracker.debian.org/tracker/CVE-2019-16884  
                        docker | CVE-2019-13139   | https://security-tracker.debian.org/tracker/CVE-2019-13139  
                        docker | CVE-2020-27534   | https://security-tracker.debian.org/tracker/CVE-2020-27534  
                        docker | CVE-2021-33183   | https://security-tracker.debian.org/tracker/CVE-2021-33183  
                        docker | CVE-2021-21284   | https://security-tracker.debian.org/tracker/CVE-2021-21284  
                        docker | CVE-2021-21285   | https://security-tracker.debian.org/tracker/CVE-2021-21285  
                        docker | CVE-2021-3162    | https://security-tracker.debian.org/tracker/CVE-2021-3162   
                        docker | CVE-2022-25365   | https://security-tracker.debian.org/tracker/CVE-2022-25365  
                 docker-engine | CVE-2026-41568   | https://security-tracker.debian.org/tracker/CVE-2026-41568  
                 docker-engine | CVE-2026-42306   | https://security-tracker.debian.org/tracker/CVE-2026-42306  
                      domoticz | CVE-2026-1001    | https://security-tracker.debian.org/tracker/CVE-2026-1001   
                       dovecot | CVE-2025-59032   | https://security-tracker.debian.org/tracker/CVE-2025-59032  
                       dovecot | CVE-2025-59028   | https://security-tracker.debian.org/tracker/CVE-2025-59028  
                       dovecot | CVE-2025-59031   | https://security-tracker.debian.org/tracker/CVE-2025-59031  
                       dovecot | CVE-2026-33603   | https://security-tracker.debian.org/tracker/CVE-2026-33603  
                       dovecot | CVE-2026-0394    | https://security-tracker.debian.org/tracker/CVE-2026-0394   
                       dovecot | CVE-2026-40016   | https://security-tracker.debian.org/tracker/CVE-2026-40016  
                       dovecot | CVE-2026-40020   | https://security-tracker.debian.org/tracker/CVE-2026-40020  
                       dovecot | CVE-2026-42006   | https://security-tracker.debian.org/tracker/CVE-2026-42006  
                       dovecot | CVE-2026-24031   | https://security-tracker.debian.org/tracker/CVE-2026-24031  
                       dovecot | CVE-2026-27857   | https://security-tracker.debian.org/tracker/CVE-2026-27857  
                       dovecot | CVE-2026-27855   | https://security-tracker.debian.org/tracker/CVE-2026-27855  
                       dovecot | CVE-2026-27858   | https://security-tracker.debian.org/tracker/CVE-2026-27858  
                       dovecot | CVE-2026-27856   | https://security-tracker.debian.org/tracker/CVE-2026-27856  
                       dovecot | CVE-2026-27860   | https://security-tracker.debian.org/tracker/CVE-2026-27860  
                       dovecot | CVE-2026-27851   | https://security-tracker.debian.org/tracker/CVE-2026-27851  
                       dovecot | CVE-2026-27859   | https://security-tracker.debian.org/tracker/CVE-2026-27859  
                      easy-rsa | CVE-2024-13454   | https://security-tracker.debian.org/tracker/CVE-2024-13454  
                          edk2 | CVE-2014-8271    | https://security-tracker.debian.org/tracker/CVE-2014-8271   
                         emlog | CVE-2021-44584   | https://security-tracker.debian.org/tracker/CVE-2021-44584  
                         emlog | CVE-2022-1526    | https://security-tracker.debian.org/tracker/CVE-2022-1526   
                         emlog | CVE-2022-3968    | https://security-tracker.debian.org/tracker/CVE-2022-3968   
                         emlog | CVE-2023-43291   | https://security-tracker.debian.org/tracker/CVE-2023-43291  
                         emlog | CVE-2024-12842   | https://security-tracker.debian.org/tracker/CVE-2024-12842  
                         emlog | CVE-2024-12846   | https://security-tracker.debian.org/tracker/CVE-2024-12846  
                         emlog | CVE-2024-12843   | https://security-tracker.debian.org/tracker/CVE-2024-12843  
                         emlog | CVE-2024-12841   | https://security-tracker.debian.org/tracker/CVE-2024-12841  
                         emlog | CVE-2024-12845   | https://security-tracker.debian.org/tracker/CVE-2024-12845  
                         emlog | CVE-2024-12844   | https://security-tracker.debian.org/tracker/CVE-2024-12844  
                         emlog | CVE-2024-46540   | https://security-tracker.debian.org/tracker/CVE-2024-46540  
                         emlog | CVE-2024-50655   | https://security-tracker.debian.org/tracker/CVE-2024-50655  
                         emlog | CVE-2025-53926   | https://security-tracker.debian.org/tracker/CVE-2025-53926  
                         emlog | CVE-2025-53923   | https://security-tracker.debian.org/tracker/CVE-2025-53923  
                         emlog | CVE-2025-53924   | https://security-tracker.debian.org/tracker/CVE-2025-53924  
                         emlog | CVE-2025-53925   | https://security-tracker.debian.org/tracker/CVE-2025-53925  
                         emlog | CVE-2025-61930   | https://security-tracker.debian.org/tracker/CVE-2025-61930  
                         emlog | CVE-2025-61769   | https://security-tracker.debian.org/tracker/CVE-2025-61769  
                         emlog | CVE-2025-47787   | https://security-tracker.debian.org/tracker/CVE-2025-47787  
                         emlog | CVE-2025-47785   | https://security-tracker.debian.org/tracker/CVE-2025-47785  
                         emlog | CVE-2025-47784   | https://security-tracker.debian.org/tracker/CVE-2025-47784  
                         emlog | CVE-2025-61597   | https://security-tracker.debian.org/tracker/CVE-2025-61597  
                         emlog | CVE-2025-61599   | https://security-tracker.debian.org/tracker/CVE-2025-61599  
                         emlog | CVE-2025-30372   | https://security-tracker.debian.org/tracker/CVE-2025-30372  
                         emlog | CVE-2025-9296    | https://security-tracker.debian.org/tracker/CVE-2025-9296   
                         emlog | CVE-2025-5886    | https://security-tracker.debian.org/tracker/CVE-2025-5886   
                         emlog | CVE-2026-22799   | https://security-tracker.debian.org/tracker/CVE-2026-22799  
                         emlog | CVE-2026-34229   | https://security-tracker.debian.org/tracker/CVE-2026-34229  
                         emlog | CVE-2026-34228   | https://security-tracker.debian.org/tracker/CVE-2026-34228  
                         emlog | CVE-2026-34607   | https://security-tracker.debian.org/tracker/CVE-2026-34607  
                         emlog | CVE-2026-21433   | https://security-tracker.debian.org/tracker/CVE-2026-21433  
                         emlog | CVE-2026-31954   | https://security-tracker.debian.org/tracker/CVE-2026-31954  
                         emlog | CVE-2026-34788   | https://security-tracker.debian.org/tracker/CVE-2026-34788  
                         emlog | CVE-2026-34787   | https://security-tracker.debian.org/tracker/CVE-2026-34787  
                        erlang | CVE-2026-48860   | https://security-tracker.debian.org/tracker/CVE-2026-48860  
                        erlang | CVE-2026-48856   | https://security-tracker.debian.org/tracker/CVE-2026-48856  
                        erlang | CVE-2026-48858   | https://security-tracker.debian.org/tracker/CVE-2026-48858  
                        erlang | CVE-2026-48855   | https://security-tracker.debian.org/tracker/CVE-2026-48855  
                        erlang | CVE-2026-42792   | https://security-tracker.debian.org/tracker/CVE-2026-42792  
                        erlang | CVE-2026-53422   | https://security-tracker.debian.org/tracker/CVE-2026-53422  
                        erlang | CVE-2026-55952   | https://security-tracker.debian.org/tracker/CVE-2026-55952  
                        erlang | CVE-2026-55950   | https://security-tracker.debian.org/tracker/CVE-2026-55950  
                        erlang | CVE-2026-55953   | https://security-tracker.debian.org/tracker/CVE-2026-55953  
                        erlang | CVE-2026-49760   | https://security-tracker.debian.org/tracker/CVE-2026-49760  
                        erlang | CVE-2026-49759   | https://security-tracker.debian.org/tracker/CVE-2026-49759  
                        erlang | CVE-2026-58227   | https://security-tracker.debian.org/tracker/CVE-2026-58227  
                        erlang | CVE-2026-55737   | https://security-tracker.debian.org/tracker/CVE-2026-55737  
                        erlang | CVE-2026-54887   | https://security-tracker.debian.org/tracker/CVE-2026-54887  
                        erlang | CVE-2026-54886   | https://security-tracker.debian.org/tracker/CVE-2026-54886  
                        erlang | CVE-2026-54891   | https://security-tracker.debian.org/tracker/CVE-2026-54891  
                        erlang | CVE-2026-59251   | https://security-tracker.debian.org/tracker/CVE-2026-59251  
                        ffmpeg | CVE-2023-50007   | https://security-tracker.debian.org/tracker/CVE-2023-50007  
                        ffmpeg | CVE-2023-50008   | https://security-tracker.debian.org/tracker/CVE-2023-50008  
                        ffmpeg | CVE-2023-50009   | https://security-tracker.debian.org/tracker/CVE-2023-50009  
                        ffmpeg | CVE-2023-50010   | https://security-tracker.debian.org/tracker/CVE-2023-50010  
                        ffmpeg | CVE-2023-49502   | https://security-tracker.debian.org/tracker/CVE-2023-49502  
                        ffmpeg | CVE-2024-31585   | https://security-tracker.debian.org/tracker/CVE-2024-31585  
                        ffmpeg | CVE-2024-31582   | https://security-tracker.debian.org/tracker/CVE-2024-31582  
                        ffmpeg | CVE-2024-31578   | https://security-tracker.debian.org/tracker/CVE-2024-31578  
                        ffmpeg | CVE-2025-12343   | https://security-tracker.debian.org/tracker/CVE-2025-12343  
                        ffmpeg | CVE-2025-1373    | https://security-tracker.debian.org/tracker/CVE-2025-1373   
                        ffmpeg | CVE-2025-10256   | https://security-tracker.debian.org/tracker/CVE-2025-10256  
                        ffmpeg | CVE-2025-1594    | https://security-tracker.debian.org/tracker/CVE-2025-1594   
                        ffmpeg | CVE-2025-25469   | https://security-tracker.debian.org/tracker/CVE-2025-25469  
                        ffmpeg | CVE-2025-25468   | https://security-tracker.debian.org/tracker/CVE-2025-25468  
                        ffmpeg | CVE-2026-64834   | https://security-tracker.debian.org/tracker/CVE-2026-64834  
                        ffmpeg | CVE-2026-64835   | https://security-tracker.debian.org/tracker/CVE-2026-64835  
                        ffmpeg | CVE-2026-64832   | https://security-tracker.debian.org/tracker/CVE-2026-64832  
                        ffmpeg | CVE-2026-64833   | https://security-tracker.debian.org/tracker/CVE-2026-64833  
                        ffmpeg | CVE-2026-64830   | https://security-tracker.debian.org/tracker/CVE-2026-64830  
                        ffmpeg | CVE-2026-30754   | https://security-tracker.debian.org/tracker/CVE-2026-30754  
                        ffmpeg | CVE-2026-96611   | https://security-tracker.debian.org/tracker/CVE-2026-96611  
                        ffmpeg | CVE-2026-137907  | https://security-tracker.debian.org/tracker/CVE-2026-137907 
                        ffmpeg | CVE-2026-137906  | https://security-tracker.debian.org/tracker/CVE-2026-137906 
                        ffmpeg | CVE-2026-137905  | https://security-tracker.debian.org/tracker/CVE-2026-137905 
                        ffmpeg | CVE-2026-137911  | https://security-tracker.debian.org/tracker/CVE-2026-137911 
                        ffmpeg | CVE-2026-137910  | https://security-tracker.debian.org/tracker/CVE-2026-137910 
                        ffmpeg | CVE-2026-137909  | https://security-tracker.debian.org/tracker/CVE-2026-137909 
                        ffmpeg | CVE-2026-65706   | https://security-tracker.debian.org/tracker/CVE-2026-65706  
                        ffmpeg | CVE-2026-65704   | https://security-tracker.debian.org/tracker/CVE-2026-65704  
                        ffmpeg | CVE-2026-65703   | https://security-tracker.debian.org/tracker/CVE-2026-65703  
                        ffmpeg | CVE-2026-65705   | https://security-tracker.debian.org/tracker/CVE-2026-65705  
                        ffmpeg | CVE-2026-52297   | https://security-tracker.debian.org/tracker/CVE-2026-52297  
                        ffmpeg | CVE-2026-52296   | https://security-tracker.debian.org/tracker/CVE-2026-52296  
                        ffmpeg | CVE-2026-52295   | https://security-tracker.debian.org/tracker/CVE-2026-52295  
                        ffmpeg | CVE-2026-66037   | https://security-tracker.debian.org/tracker/CVE-2026-66037  
                        ffmpeg | CVE-2026-66039   | https://security-tracker.debian.org/tracker/CVE-2026-66039  
                        ffmpeg | CVE-2026-66040   | https://security-tracker.debian.org/tracker/CVE-2026-66040  
                        ffmpeg | CVE-2026-66036   | https://security-tracker.debian.org/tracker/CVE-2026-66036  
                        ffmpeg | CVE-2026-66038   | https://security-tracker.debian.org/tracker/CVE-2026-66038  
                        ffmpeg | CVE-2026-40962   | https://security-tracker.debian.org/tracker/CVE-2026-40962  
                        ffmpeg | CVE-2026-125203  | https://security-tracker.debian.org/tracker/CVE-2026-125203 
                        ffmpeg | CVE-2026-125226  | https://security-tracker.debian.org/tracker/CVE-2026-125226 
                        ffmpeg | CVE-2026-125227  | https://security-tracker.debian.org/tracker/CVE-2026-125227 
                        ffmpeg | CVE-2026-125201  | https://security-tracker.debian.org/tracker/CVE-2026-125201 
                        ffmpeg | CVE-2026-125257  | https://security-tracker.debian.org/tracker/CVE-2026-125257 
                        ffmpeg | CVE-2026-125206  | https://security-tracker.debian.org/tracker/CVE-2026-125206 
                        ffmpeg | CVE-2026-125216  | https://security-tracker.debian.org/tracker/CVE-2026-125216 
                        ffmpeg | CVE-2026-125261  | https://security-tracker.debian.org/tracker/CVE-2026-125261 
                        ffmpeg | CVE-2026-125209  | https://security-tracker.debian.org/tracker/CVE-2026-125209 
                        ffmpeg | CVE-2026-125250  | https://security-tracker.debian.org/tracker/CVE-2026-125250 
                        ffmpeg | CVE-2026-125242  | https://security-tracker.debian.org/tracker/CVE-2026-125242 
                        ffmpeg | CVE-2026-125204  | https://security-tracker.debian.org/tracker/CVE-2026-125204 
                        ffmpeg | CVE-2026-125245  | https://security-tracker.debian.org/tracker/CVE-2026-125245 
                        ffmpeg | CVE-2026-125231  | https://security-tracker.debian.org/tracker/CVE-2026-125231 
                        ffmpeg | CVE-2026-125264  | https://security-tracker.debian.org/tracker/CVE-2026-125264 
                        ffmpeg | CVE-2026-125266  | https://security-tracker.debian.org/tracker/CVE-2026-125266 
                        ffmpeg | CVE-2026-125267  | https://security-tracker.debian.org/tracker/CVE-2026-125267 
                        ffmpeg | CVE-2026-125224  | https://security-tracker.debian.org/tracker/CVE-2026-125224 
                        ffmpeg | CVE-2026-125260  | https://security-tracker.debian.org/tracker/CVE-2026-125260 
                        ffmpeg | CVE-2026-125259  | https://security-tracker.debian.org/tracker/CVE-2026-125259 
                        ffmpeg | CVE-2026-125221  | https://security-tracker.debian.org/tracker/CVE-2026-125221 
                        ffmpeg | CVE-2026-125210  | https://security-tracker.debian.org/tracker/CVE-2026-125210 
                        ffmpeg | CVE-2026-125240  | https://security-tracker.debian.org/tracker/CVE-2026-125240 
                        ffmpeg | CVE-2026-125214  | https://security-tracker.debian.org/tracker/CVE-2026-125214 
                        ffmpeg | CVE-2026-125255  | https://security-tracker.debian.org/tracker/CVE-2026-125255 
                        ffmpeg | CVE-2026-125235  | https://security-tracker.debian.org/tracker/CVE-2026-125235 
                        ffmpeg | CVE-2026-125205  | https://security-tracker.debian.org/tracker/CVE-2026-125205 
                        ffmpeg | CVE-2026-125244  | https://security-tracker.debian.org/tracker/CVE-2026-125244 
                        ffmpeg | CVE-2026-125238  | https://security-tracker.debian.org/tracker/CVE-2026-125238 
                        ffmpeg | CVE-2026-125239  | https://security-tracker.debian.org/tracker/CVE-2026-125239 
                        ffmpeg | CVE-2026-125241  | https://security-tracker.debian.org/tracker/CVE-2026-125241 
                        ffmpeg | CVE-2026-125217  | https://security-tracker.debian.org/tracker/CVE-2026-125217 
                        ffmpeg | CVE-2026-125202  | https://security-tracker.debian.org/tracker/CVE-2026-125202 
                        ffmpeg | CVE-2026-125268  | https://security-tracker.debian.org/tracker/CVE-2026-125268 
                        ffmpeg | CVE-2026-125208  | https://security-tracker.debian.org/tracker/CVE-2026-125208 
                        ffmpeg | CVE-2026-125254  | https://security-tracker.debian.org/tracker/CVE-2026-125254 
                        ffmpeg | CVE-2026-125222  | https://security-tracker.debian.org/tracker/CVE-2026-125222 
                        ffmpeg | CVE-2026-125213  | https://security-tracker.debian.org/tracker/CVE-2026-125213 
                        ffmpeg | CVE-2026-125246  | https://security-tracker.debian.org/tracker/CVE-2026-125246 
                        ffmpeg | CVE-2026-125211  | https://security-tracker.debian.org/tracker/CVE-2026-125211 
                        ffmpeg | CVE-2026-125243  | https://security-tracker.debian.org/tracker/CVE-2026-125243 
                        ffmpeg | CVE-2026-125225  | https://security-tracker.debian.org/tracker/CVE-2026-125225 
                        ffmpeg | CVE-2026-125232  | https://security-tracker.debian.org/tracker/CVE-2026-125232 
                        ffmpeg | CVE-2026-125230  | https://security-tracker.debian.org/tracker/CVE-2026-125230 
                        ffmpeg | CVE-2026-125219  | https://security-tracker.debian.org/tracker/CVE-2026-125219 
                        ffmpeg | CVE-2026-125251  | https://security-tracker.debian.org/tracker/CVE-2026-125251 
                        ffmpeg | CVE-2026-125256  | https://security-tracker.debian.org/tracker/CVE-2026-125256 
                        ffmpeg | CVE-2026-125258  | https://security-tracker.debian.org/tracker/CVE-2026-125258 
                        ffmpeg | CVE-2026-125252  | https://security-tracker.debian.org/tracker/CVE-2026-125252 
                        ffmpeg | CVE-2026-125270  | https://security-tracker.debian.org/tracker/CVE-2026-125270 
                        ffmpeg | CVE-2026-125262  | https://security-tracker.debian.org/tracker/CVE-2026-125262 
                        ffmpeg | CVE-2026-125269  | https://security-tracker.debian.org/tracker/CVE-2026-125269 
                        ffmpeg | CVE-2026-125207  | https://security-tracker.debian.org/tracker/CVE-2026-125207 
                        ffmpeg | CVE-2026-125228  | https://security-tracker.debian.org/tracker/CVE-2026-125228 
                        ffmpeg | CVE-2026-125247  | https://security-tracker.debian.org/tracker/CVE-2026-125247 
                        ffmpeg | CVE-2026-125212  | https://security-tracker.debian.org/tracker/CVE-2026-125212 
                        ffmpeg | CVE-2026-125218  | https://security-tracker.debian.org/tracker/CVE-2026-125218 
                        ffmpeg | CVE-2026-125200  | https://security-tracker.debian.org/tracker/CVE-2026-125200 
                        ffmpeg | CVE-2026-125220  | https://security-tracker.debian.org/tracker/CVE-2026-125220 
                        ffmpeg | CVE-2026-125265  | https://security-tracker.debian.org/tracker/CVE-2026-125265 
                        ffmpeg | CVE-2026-125229  | https://security-tracker.debian.org/tracker/CVE-2026-125229 
                        ffmpeg | CVE-2026-125236  | https://security-tracker.debian.org/tracker/CVE-2026-125236 
                        ffmpeg | CVE-2026-125233  | https://security-tracker.debian.org/tracker/CVE-2026-125233 
                        ffmpeg | CVE-2026-125253  | https://security-tracker.debian.org/tracker/CVE-2026-125253 
                        ffmpeg | CVE-2026-125234  | https://security-tracker.debian.org/tracker/CVE-2026-125234 
                        ffmpeg | CVE-2026-135729  | https://security-tracker.debian.org/tracker/CVE-2026-135729 
                        ffmpeg | CVE-2026-135710  | https://security-tracker.debian.org/tracker/CVE-2026-135710 
                        ffmpeg | CVE-2026-135743  | https://security-tracker.debian.org/tracker/CVE-2026-135743 
                        ffmpeg | CVE-2026-135733  | https://security-tracker.debian.org/tracker/CVE-2026-135733 
                        ffmpeg | CVE-2026-135727  | https://security-tracker.debian.org/tracker/CVE-2026-135727 
                        ffmpeg | CVE-2026-135709  | https://security-tracker.debian.org/tracker/CVE-2026-135709 
                        ffmpeg | CVE-2026-135714  | https://security-tracker.debian.org/tracker/CVE-2026-135714 
                        ffmpeg | CVE-2026-135704  | https://security-tracker.debian.org/tracker/CVE-2026-135704 
                        ffmpeg | CVE-2026-135707  | https://security-tracker.debian.org/tracker/CVE-2026-135707 
                        ffmpeg | CVE-2026-135711  | https://security-tracker.debian.org/tracker/CVE-2026-135711 
                        ffmpeg | CVE-2026-135737  | https://security-tracker.debian.org/tracker/CVE-2026-135737 
                        ffmpeg | CVE-2026-135723  | https://security-tracker.debian.org/tracker/CVE-2026-135723 
                        ffmpeg | CVE-2026-135740  | https://security-tracker.debian.org/tracker/CVE-2026-135740 
                        ffmpeg | CVE-2026-135731  | https://security-tracker.debian.org/tracker/CVE-2026-135731 
                        ffmpeg | CVE-2026-135724  | https://security-tracker.debian.org/tracker/CVE-2026-135724 
                        ffmpeg | CVE-2026-135726  | https://security-tracker.debian.org/tracker/CVE-2026-135726 
                        ffmpeg | CVE-2026-135730  | https://security-tracker.debian.org/tracker/CVE-2026-135730 
                        ffmpeg | CVE-2026-135735  | https://security-tracker.debian.org/tracker/CVE-2026-135735 
                        ffmpeg | CVE-2026-135738  | https://security-tracker.debian.org/tracker/CVE-2026-135738 
                        ffmpeg | CVE-2026-135742  | https://security-tracker.debian.org/tracker/CVE-2026-135742 
                        ffmpeg | CVE-2026-135734  | https://security-tracker.debian.org/tracker/CVE-2026-135734 
                        ffmpeg | CVE-2026-135713  | https://security-tracker.debian.org/tracker/CVE-2026-135713 
                        ffmpeg | CVE-2026-135745  | https://security-tracker.debian.org/tracker/CVE-2026-135745 
                        ffmpeg | CVE-2026-135715  | https://security-tracker.debian.org/tracker/CVE-2026-135715 
                        ffmpeg | CVE-2026-135705  | https://security-tracker.debian.org/tracker/CVE-2026-135705 
                        ffmpeg | CVE-2026-135741  | https://security-tracker.debian.org/tracker/CVE-2026-135741 
                        ffmpeg | CVE-2026-135725  | https://security-tracker.debian.org/tracker/CVE-2026-135725 
                        ffmpeg | CVE-2026-135728  | https://security-tracker.debian.org/tracker/CVE-2026-135728 
                        ffmpeg | CVE-2026-135719  | https://security-tracker.debian.org/tracker/CVE-2026-135719 
                        ffmpeg | CVE-2026-135722  | https://security-tracker.debian.org/tracker/CVE-2026-135722 
                        ffmpeg | CVE-2026-135706  | https://security-tracker.debian.org/tracker/CVE-2026-135706 
                        ffmpeg | CVE-2026-135732  | https://security-tracker.debian.org/tracker/CVE-2026-135732 
                        ffmpeg | CVE-2026-135721  | https://security-tracker.debian.org/tracker/CVE-2026-135721 
                        ffmpeg | CVE-2026-135744  | https://security-tracker.debian.org/tracker/CVE-2026-135744 
                        ffmpeg | CVE-2026-135703  | https://security-tracker.debian.org/tracker/CVE-2026-135703 
                        ffmpeg | CVE-2026-135712  | https://security-tracker.debian.org/tracker/CVE-2026-135712 
                        ffmpeg | CVE-2026-135736  | https://security-tracker.debian.org/tracker/CVE-2026-135736 
                        ffmpeg | CVE-2026-135716  | https://security-tracker.debian.org/tracker/CVE-2026-135716 
                        ffmpeg | CVE-2026-107696  | https://security-tracker.debian.org/tracker/CVE-2026-107696 
                        ffmpeg | CVE-2026-107675  | https://security-tracker.debian.org/tracker/CVE-2026-107675 
                        ffmpeg | CVE-2026-107698  | https://security-tracker.debian.org/tracker/CVE-2026-107698 
                        ffmpeg | CVE-2026-107676  | https://security-tracker.debian.org/tracker/CVE-2026-107676 
                        ffmpeg | CVE-2026-107695  | https://security-tracker.debian.org/tracker/CVE-2026-107695 
                        ffmpeg | CVE-2026-107678  | https://security-tracker.debian.org/tracker/CVE-2026-107678 
                        ffmpeg | CVE-2026-107677  | https://security-tracker.debian.org/tracker/CVE-2026-107677 
                        ffmpeg | CVE-2026-107660  | https://security-tracker.debian.org/tracker/CVE-2026-107660 
                        ffmpeg | CVE-2026-107697  | https://security-tracker.debian.org/tracker/CVE-2026-107697 
                        ffmpeg | CVE-2026-70631   | https://security-tracker.debian.org/tracker/CVE-2026-70631  
                        ffmpeg | CVE-2026-70628   | https://security-tracker.debian.org/tracker/CVE-2026-70628  
                        ffmpeg | CVE-2026-70630   | https://security-tracker.debian.org/tracker/CVE-2026-70630  
                        ffmpeg | CVE-2026-70629   | https://security-tracker.debian.org/tracker/CVE-2026-70629  
                        ffmpeg | CVE-2026-70632   | https://security-tracker.debian.org/tracker/CVE-2026-70632  
                        ffmpeg | CVE-2026-125070  | https://security-tracker.debian.org/tracker/CVE-2026-125070 
                        ffmpeg | CVE-2026-125064  | https://security-tracker.debian.org/tracker/CVE-2026-125064 
                        ffmpeg | CVE-2026-125073  | https://security-tracker.debian.org/tracker/CVE-2026-125073 
                        ffmpeg | CVE-2026-125068  | https://security-tracker.debian.org/tracker/CVE-2026-125068 
                        ffmpeg | CVE-2026-125069  | https://security-tracker.debian.org/tracker/CVE-2026-125069 
                        ffmpeg | CVE-2026-125067  | https://security-tracker.debian.org/tracker/CVE-2026-125067 
                        ffmpeg | CVE-2026-125097  | https://security-tracker.debian.org/tracker/CVE-2026-125097 
                        ffmpeg | CVE-2026-125065  | https://security-tracker.debian.org/tracker/CVE-2026-125065 
                        ffmpeg | CVE-2026-125099  | https://security-tracker.debian.org/tracker/CVE-2026-125099 
                        ffmpeg | CVE-2026-125071  | https://security-tracker.debian.org/tracker/CVE-2026-125071 
                        ffmpeg | CVE-2026-125096  | https://security-tracker.debian.org/tracker/CVE-2026-125096 
                        ffmpeg | CVE-2026-125066  | https://security-tracker.debian.org/tracker/CVE-2026-125066 
                        ffmpeg | CVE-2026-125098  | https://security-tracker.debian.org/tracker/CVE-2026-125098 
                        ffmpeg | CVE-2026-125095  | https://security-tracker.debian.org/tracker/CVE-2026-125095 
                        ffmpeg | CVE-2026-125072  | https://security-tracker.debian.org/tracker/CVE-2026-125072 
                        ffmpeg | CVE-2026-125102  | https://security-tracker.debian.org/tracker/CVE-2026-125102 
                        ffmpeg | CVE-2026-125178  | https://security-tracker.debian.org/tracker/CVE-2026-125178 
                        ffmpeg | CVE-2026-125185  | https://security-tracker.debian.org/tracker/CVE-2026-125185 
                        ffmpeg | CVE-2026-125177  | https://security-tracker.debian.org/tracker/CVE-2026-125177 
                        ffmpeg | CVE-2026-125186  | https://security-tracker.debian.org/tracker/CVE-2026-125186 
                        ffmpeg | CVE-2026-125179  | https://security-tracker.debian.org/tracker/CVE-2026-125179 
                        ffmpeg | CVE-2026-125194  | https://security-tracker.debian.org/tracker/CVE-2026-125194 
                        ffmpeg | CVE-2026-125188  | https://security-tracker.debian.org/tracker/CVE-2026-125188 
                        ffmpeg | CVE-2026-125171  | https://security-tracker.debian.org/tracker/CVE-2026-125171 
                        ffmpeg | CVE-2026-125182  | https://security-tracker.debian.org/tracker/CVE-2026-125182 
                        ffmpeg | CVE-2026-125183  | https://security-tracker.debian.org/tracker/CVE-2026-125183 
                        ffmpeg | CVE-2026-125197  | https://security-tracker.debian.org/tracker/CVE-2026-125197 
                        ffmpeg | CVE-2026-125103  | https://security-tracker.debian.org/tracker/CVE-2026-125103 
                        ffmpeg | CVE-2026-125101  | https://security-tracker.debian.org/tracker/CVE-2026-125101 
                        ffmpeg | CVE-2026-125187  | https://security-tracker.debian.org/tracker/CVE-2026-125187 
                        ffmpeg | CVE-2026-125193  | https://security-tracker.debian.org/tracker/CVE-2026-125193 
                        ffmpeg | CVE-2026-125198  | https://security-tracker.debian.org/tracker/CVE-2026-125198 
                        ffmpeg | CVE-2026-125184  | https://security-tracker.debian.org/tracker/CVE-2026-125184 
                        ffmpeg | CVE-2026-125100  | https://security-tracker.debian.org/tracker/CVE-2026-125100 
                        ffmpeg | CVE-2026-125195  | https://security-tracker.debian.org/tracker/CVE-2026-125195 
                        ffmpeg | CVE-2026-125192  | https://security-tracker.debian.org/tracker/CVE-2026-125192 
                        ffmpeg | CVE-2026-125170  | https://security-tracker.debian.org/tracker/CVE-2026-125170 
                        ffmpeg | CVE-2026-125181  | https://security-tracker.debian.org/tracker/CVE-2026-125181 
                        ffmpeg | CVE-2026-125176  | https://security-tracker.debian.org/tracker/CVE-2026-125176 
                        ffmpeg | CVE-2026-125104  | https://security-tracker.debian.org/tracker/CVE-2026-125104 
                        ffmpeg | CVE-2026-125175  | https://security-tracker.debian.org/tracker/CVE-2026-125175 
                        ffmpeg | CVE-2026-125191  | https://security-tracker.debian.org/tracker/CVE-2026-125191 
                        ffmpeg | CVE-2026-125174  | https://security-tracker.debian.org/tracker/CVE-2026-125174 
                        ffmpeg | CVE-2026-125190  | https://security-tracker.debian.org/tracker/CVE-2026-125190 
                        ffmpeg | CVE-2026-30998   | https://security-tracker.debian.org/tracker/CVE-2026-30998  
                        ffmpeg | CVE-2026-30997   | https://security-tracker.debian.org/tracker/CVE-2026-30997  
                        ffmpeg | CVE-2026-30999   | https://security-tracker.debian.org/tracker/CVE-2026-30999  
                       flannel | CVE-2026-32241   | https://security-tracker.debian.org/tracker/CVE-2026-32241  
                    fluent-bit | CVE-2025-29477   | https://security-tracker.debian.org/tracker/CVE-2025-29477  
                    fluent-bit | CVE-2025-29478   | https://security-tracker.debian.org/tracker/CVE-2025-29478  
                         forge | CVE-2025-66030   | https://security-tracker.debian.org/tracker/CVE-2025-66030  
                         forge | CVE-2025-66031   | https://security-tracker.debian.org/tracker/CVE-2025-66031  
                         forge | CVE-2025-12816   | https://security-tracker.debian.org/tracker/CVE-2025-12816  
                         forge | CVE-2026-118776  | https://security-tracker.debian.org/tracker/CVE-2026-118776 
                         forge | CVE-2026-118782  | https://security-tracker.debian.org/tracker/CVE-2026-118782 
                         forge | CVE-2026-118777  | https://security-tracker.debian.org/tracker/CVE-2026-118777 
                         forge | CVE-2026-118779  | https://security-tracker.debian.org/tracker/CVE-2026-118779 
                         forge | CVE-2026-118775  | https://security-tracker.debian.org/tracker/CVE-2026-118775 
                         forge | CVE-2026-118780  | https://security-tracker.debian.org/tracker/CVE-2026-118780 
                         forge | CVE-2026-118778  | https://security-tracker.debian.org/tracker/CVE-2026-118778 
                         forge | CVE-2026-118774  | https://security-tracker.debian.org/tracker/CVE-2026-118774 
                         forge | CVE-2026-118781  | https://security-tracker.debian.org/tracker/CVE-2026-118781 
                         forge | CVE-2026-33891   | https://security-tracker.debian.org/tracker/CVE-2026-33891  
                         forge | CVE-2026-33896   | https://security-tracker.debian.org/tracker/CVE-2026-33896  
                         forge | CVE-2026-33895   | https://security-tracker.debian.org/tracker/CVE-2026-33895  
                         forge | CVE-2026-33894   | https://security-tracker.debian.org/tracker/CVE-2026-33894  
                         forge | CVE-2026-119190  | https://security-tracker.debian.org/tracker/CVE-2026-119190 
                         forge | CVE-2026-119186  | https://security-tracker.debian.org/tracker/CVE-2026-119186 
                         forge | CVE-2026-119191  | https://security-tracker.debian.org/tracker/CVE-2026-119191 
                         forge | CVE-2026-119187  | https://security-tracker.debian.org/tracker/CVE-2026-119187 
                         forge | CVE-2026-119189  | https://security-tracker.debian.org/tracker/CVE-2026-119189 
                         forge | CVE-2026-119188  | https://security-tracker.debian.org/tracker/CVE-2026-119188 
                         forge | CVE-2026-125336  | https://security-tracker.debian.org/tracker/CVE-2026-125336 
                         forge | CVE-2026-125332  | https://security-tracker.debian.org/tracker/CVE-2026-125332 
                         forge | CVE-2026-125334  | https://security-tracker.debian.org/tracker/CVE-2026-125334 
                         forge | CVE-2026-125335  | https://security-tracker.debian.org/tracker/CVE-2026-125335 
                         forge | CVE-2026-125333  | https://security-tracker.debian.org/tracker/CVE-2026-125333 
                       freerdp | CVE-2026-55648   | https://security-tracker.debian.org/tracker/CVE-2026-55648  
                       freerdp | CVE-2026-137077  | https://security-tracker.debian.org/tracker/CVE-2026-137077 
                       freerdp | CVE-2026-27951   | https://security-tracker.debian.org/tracker/CVE-2026-27951  
                       freerdp | CVE-2026-27950   | https://security-tracker.debian.org/tracker/CVE-2026-27950  
                       freerdp | CVE-2026-91962   | https://security-tracker.debian.org/tracker/CVE-2026-91962  
                       freerdp | CVE-2026-91960   | https://security-tracker.debian.org/tracker/CVE-2026-91960  
                       freerdp | CVE-2026-91954   | https://security-tracker.debian.org/tracker/CVE-2026-91954  
                       freerdp | CVE-2026-91961   | https://security-tracker.debian.org/tracker/CVE-2026-91961  
                       freerdp | CVE-2026-91946   | https://security-tracker.debian.org/tracker/CVE-2026-91946  
                       freerdp | CVE-2026-91947   | https://security-tracker.debian.org/tracker/CVE-2026-91947  
                       freerdp | CVE-2026-91957   | https://security-tracker.debian.org/tracker/CVE-2026-91957  
                       freerdp | CVE-2026-91959   | https://security-tracker.debian.org/tracker/CVE-2026-91959  
                       freerdp | CVE-2026-91956   | https://security-tracker.debian.org/tracker/CVE-2026-91956  
                       freerdp | CVE-2026-91955   | https://security-tracker.debian.org/tracker/CVE-2026-91955  
                       freerdp | CVE-2026-91950   | https://security-tracker.debian.org/tracker/CVE-2026-91950  
                       freerdp | CVE-2026-91964   | https://security-tracker.debian.org/tracker/CVE-2026-91964  
                       freerdp | CVE-2026-91963   | https://security-tracker.debian.org/tracker/CVE-2026-91963  
                       freerdp | CVE-2026-91953   | https://security-tracker.debian.org/tracker/CVE-2026-91953  
                       freerdp | CVE-2026-22854   | https://security-tracker.debian.org/tracker/CVE-2026-22854  
                       freerdp | CVE-2026-22851   | https://security-tracker.debian.org/tracker/CVE-2026-22851  
                       freerdp | CVE-2026-22859   | https://security-tracker.debian.org/tracker/CVE-2026-22859  
                       freerdp | CVE-2026-22857   | https://security-tracker.debian.org/tracker/CVE-2026-22857  
                       freerdp | CVE-2026-22858   | https://security-tracker.debian.org/tracker/CVE-2026-22858  
                       freerdp | CVE-2026-22853   | https://security-tracker.debian.org/tracker/CVE-2026-22853  
                       freerdp | CVE-2026-22855   | https://security-tracker.debian.org/tracker/CVE-2026-22855  
                       freerdp | CVE-2026-22856   | https://security-tracker.debian.org/tracker/CVE-2026-22856  
                       freerdp | CVE-2026-22852   | https://security-tracker.debian.org/tracker/CVE-2026-22852  
                       freerdp | CVE-2026-145068  | https://security-tracker.debian.org/tracker/CVE-2026-145068 
                       freerdp | CVE-2026-145044  | https://security-tracker.debian.org/tracker/CVE-2026-145044 
                       freerdp | CVE-2026-145087  | https://security-tracker.debian.org/tracker/CVE-2026-145087 
                       freerdp | CVE-2026-145046  | https://security-tracker.debian.org/tracker/CVE-2026-145046 
                       freerdp | CVE-2026-145084  | https://security-tracker.debian.org/tracker/CVE-2026-145084 
                       freerdp | CVE-2026-145090  | https://security-tracker.debian.org/tracker/CVE-2026-145090 
                       freerdp | CVE-2026-145027  | https://security-tracker.debian.org/tracker/CVE-2026-145027 
                       freerdp | CVE-2026-109677  | https://security-tracker.debian.org/tracker/CVE-2026-109677 
                       freerdp | CVE-2026-137454  | https://security-tracker.debian.org/tracker/CVE-2026-137454 
                       freerdp | CVE-2026-137456  | https://security-tracker.debian.org/tracker/CVE-2026-137456 
                       freerdp | CVE-2026-137452  | https://security-tracker.debian.org/tracker/CVE-2026-137452 
                       freerdp | CVE-2026-137462  | https://security-tracker.debian.org/tracker/CVE-2026-137462 
                       freerdp | CVE-2026-137455  | https://security-tracker.debian.org/tracker/CVE-2026-137455 
                       freerdp | CVE-2026-137453  | https://security-tracker.debian.org/tracker/CVE-2026-137453 
                       freerdp | CVE-2026-137459  | https://security-tracker.debian.org/tracker/CVE-2026-137459 
                       freerdp | CVE-2026-68579   | https://security-tracker.debian.org/tracker/CVE-2026-68579  
                       freerdp | CVE-2026-68580   | https://security-tracker.debian.org/tracker/CVE-2026-68580  
                       freerdp | CVE-2026-110832  | https://security-tracker.debian.org/tracker/CVE-2026-110832 
                       freerdp | CVE-2026-110837  | https://security-tracker.debian.org/tracker/CVE-2026-110837 
                       freerdp | CVE-2026-110834  | https://security-tracker.debian.org/tracker/CVE-2026-110834 
                       freerdp | CVE-2026-110830  | https://security-tracker.debian.org/tracker/CVE-2026-110830 
                       freerdp | CVE-2026-67288   | https://security-tracker.debian.org/tracker/CVE-2026-67288  
                       freerdp | CVE-2026-67290   | https://security-tracker.debian.org/tracker/CVE-2026-67290  
                       freerdp | CVE-2026-67294   | https://security-tracker.debian.org/tracker/CVE-2026-67294  
                       freerdp | CVE-2026-67289   | https://security-tracker.debian.org/tracker/CVE-2026-67289  
                       freerdp | CVE-2026-67293   | https://security-tracker.debian.org/tracker/CVE-2026-67293  
                       freerdp | CVE-2026-67296   | https://security-tracker.debian.org/tracker/CVE-2026-67296  
                       freerdp | CVE-2026-67295   | https://security-tracker.debian.org/tracker/CVE-2026-67295  
                       freerdp | CVE-2026-67299   | https://security-tracker.debian.org/tracker/CVE-2026-67299  
                       freerdp | CVE-2026-67298   | https://security-tracker.debian.org/tracker/CVE-2026-67298  
                       freerdp | CVE-2026-67291   | https://security-tracker.debian.org/tracker/CVE-2026-67291  
                       freerdp | CVE-2026-67297   | https://security-tracker.debian.org/tracker/CVE-2026-67297  
                       freerdp | CVE-2026-67292   | https://security-tracker.debian.org/tracker/CVE-2026-67292  
                       freerdp | CVE-2026-29775   | https://security-tracker.debian.org/tracker/CVE-2026-29775  
                       freerdp | CVE-2026-29776   | https://security-tracker.debian.org/tracker/CVE-2026-29776  
                       freerdp | CVE-2026-29774   | https://security-tracker.debian.org/tracker/CVE-2026-29774  
                       freerdp | CVE-2026-64624   | https://security-tracker.debian.org/tracker/CVE-2026-64624  
                       freerdp | CVE-2026-64620   | https://security-tracker.debian.org/tracker/CVE-2026-64620  
                       freerdp | CVE-2026-31897   | https://security-tracker.debian.org/tracker/CVE-2026-31897  
                       freerdp | CVE-2026-31885   | https://security-tracker.debian.org/tracker/CVE-2026-31885  
                       freerdp | CVE-2026-31883   | https://security-tracker.debian.org/tracker/CVE-2026-31883  
                       freerdp | CVE-2026-31806   | https://security-tracker.debian.org/tracker/CVE-2026-31806  
                       freerdp | CVE-2026-31884   | https://security-tracker.debian.org/tracker/CVE-2026-31884  
                       freerdp | CVE-2026-27015   | https://security-tracker.debian.org/tracker/CVE-2026-27015  
                       freerdp | CVE-2026-33995   | https://security-tracker.debian.org/tracker/CVE-2026-33995  
                       freerdp | CVE-2026-33986   | https://security-tracker.debian.org/tracker/CVE-2026-33986  
                       freerdp | CVE-2026-33983   | https://security-tracker.debian.org/tracker/CVE-2026-33983  
                       freerdp | CVE-2026-33985   | https://security-tracker.debian.org/tracker/CVE-2026-33985  
                       freerdp | CVE-2026-33987   | https://security-tracker.debian.org/tracker/CVE-2026-33987  
                       freerdp | CVE-2026-33977   | https://security-tracker.debian.org/tracker/CVE-2026-33977  
                       freerdp | CVE-2026-33984   | https://security-tracker.debian.org/tracker/CVE-2026-33984  
                       freerdp | CVE-2026-33952   | https://security-tracker.debian.org/tracker/CVE-2026-33952  
                       freerdp | CVE-2026-33982   | https://security-tracker.debian.org/tracker/CVE-2026-33982  
                       freerdp | CVE-2026-40254   | https://security-tracker.debian.org/tracker/CVE-2026-40254  
                       freerdp | CVE-2026-55191   | https://security-tracker.debian.org/tracker/CVE-2026-55191  
                       freerdp | CVE-2026-55192   | https://security-tracker.debian.org/tracker/CVE-2026-55192  
                       freerdp | CVE-2026-55193   | https://security-tracker.debian.org/tracker/CVE-2026-55193  
                       freerdp | CVE-2026-55194   | https://security-tracker.debian.org/tracker/CVE-2026-55194  
                       freerdp | CVE-2026-26271   | https://security-tracker.debian.org/tracker/CVE-2026-26271  
                       freerdp | CVE-2026-24491   | https://security-tracker.debian.org/tracker/CVE-2026-24491  
                       freerdp | CVE-2026-57157   | https://security-tracker.debian.org/tracker/CVE-2026-57157  
                       freerdp | CVE-2026-57156   | https://security-tracker.debian.org/tracker/CVE-2026-57156  
                       freerdp | CVE-2026-40033   | https://security-tracker.debian.org/tracker/CVE-2026-40033  
                       freerdp | CVE-2026-26986   | https://security-tracker.debian.org/tracker/CVE-2026-26986  
                       freerdp | CVE-2026-26965   | https://security-tracker.debian.org/tracker/CVE-2026-26965  
                       freerdp | CVE-2026-26955   | https://security-tracker.debian.org/tracker/CVE-2026-26955  
                       freerdp | CVE-2026-121411  | https://security-tracker.debian.org/tracker/CVE-2026-121411 
                       freerdp | CVE-2026-121406  | https://security-tracker.debian.org/tracker/CVE-2026-121406 
                       freerdp | CVE-2026-121407  | https://security-tracker.debian.org/tracker/CVE-2026-121407 
                       freerdp | CVE-2026-121408  | https://security-tracker.debian.org/tracker/CVE-2026-121408 
                       freerdp | CVE-2026-121409  | https://security-tracker.debian.org/tracker/CVE-2026-121409 
                       freerdp | CVE-2026-121403  | https://security-tracker.debian.org/tracker/CVE-2026-121403 
                       freerdp | CVE-2026-121405  | https://security-tracker.debian.org/tracker/CVE-2026-121405 
                       freerdp | CVE-2026-121404  | https://security-tracker.debian.org/tracker/CVE-2026-121404 
                       freerdp | CVE-2026-121401  | https://security-tracker.debian.org/tracker/CVE-2026-121401 
                       freerdp | CVE-2026-121402  | https://security-tracker.debian.org/tracker/CVE-2026-121402 
                       freerdp | CVE-2026-121410  | https://security-tracker.debian.org/tracker/CVE-2026-121410 
                       freerdp | CVE-2026-121400  | https://security-tracker.debian.org/tracker/CVE-2026-121400 
                       freerdp | CVE-2026-56297   | https://security-tracker.debian.org/tracker/CVE-2026-56297  
                       freerdp | CVE-2026-24677   | https://security-tracker.debian.org/tracker/CVE-2026-24677  
                       freerdp | CVE-2026-24678   | https://security-tracker.debian.org/tracker/CVE-2026-24678  
                       freerdp | CVE-2026-24680   | https://security-tracker.debian.org/tracker/CVE-2026-24680  
                       freerdp | CVE-2026-45700   | https://security-tracker.debian.org/tracker/CVE-2026-45700  
                       freerdp | CVE-2026-111373  | https://security-tracker.debian.org/tracker/CVE-2026-111373 
                       freerdp | CVE-2026-111382  | https://security-tracker.debian.org/tracker/CVE-2026-111382 
                       freerdp | CVE-2026-111381  | https://security-tracker.debian.org/tracker/CVE-2026-111381 
                       freerdp | CVE-2026-111379  | https://security-tracker.debian.org/tracker/CVE-2026-111379 
                       freerdp | CVE-2026-111377  | https://security-tracker.debian.org/tracker/CVE-2026-111377 
                       freerdp | CVE-2026-67306   | https://security-tracker.debian.org/tracker/CVE-2026-67306  
                       freerdp | CVE-2026-67303   | https://security-tracker.debian.org/tracker/CVE-2026-67303  
                       freerdp | CVE-2026-67301   | https://security-tracker.debian.org/tracker/CVE-2026-67301  
                       freerdp | CVE-2026-67304   | https://security-tracker.debian.org/tracker/CVE-2026-67304  
                       freerdp | CVE-2026-67300   | https://security-tracker.debian.org/tracker/CVE-2026-67300  
                       freerdp | CVE-2026-67305   | https://security-tracker.debian.org/tracker/CVE-2026-67305  
                       freerdp | CVE-2026-67302   | https://security-tracker.debian.org/tracker/CVE-2026-67302  
                       freerdp | CVE-2026-125394  | https://security-tracker.debian.org/tracker/CVE-2026-125394 
                       freerdp | CVE-2026-109247  | https://security-tracker.debian.org/tracker/CVE-2026-109247 
                       freerdp | CVE-2026-109254  | https://security-tracker.debian.org/tracker/CVE-2026-109254 
                       freerdp | CVE-2026-109242  | https://security-tracker.debian.org/tracker/CVE-2026-109242 
                       freerdp | CVE-2026-109241  | https://security-tracker.debian.org/tracker/CVE-2026-109241 
                       freerdp | CVE-2026-109244  | https://security-tracker.debian.org/tracker/CVE-2026-109244 
                       freerdp | CVE-2026-109251  | https://security-tracker.debian.org/tracker/CVE-2026-109251 
                       freerdp | CVE-2026-109246  | https://security-tracker.debian.org/tracker/CVE-2026-109246 
                       freerdp | CVE-2026-85090   | https://security-tracker.debian.org/tracker/CVE-2026-85090  
                       freerdp | CVE-2026-55827   | https://security-tracker.debian.org/tracker/CVE-2026-55827  
                       freerdp | CVE-2026-23883   | https://security-tracker.debian.org/tracker/CVE-2026-23883  
                       freerdp | CVE-2026-23884   | https://security-tracker.debian.org/tracker/CVE-2026-23884  
                       freerdp | CVE-2026-114047  | https://security-tracker.debian.org/tracker/CVE-2026-114047 
                       freerdp | CVE-2026-114043  | https://security-tracker.debian.org/tracker/CVE-2026-114043 
                       freerdp | CVE-2026-114044  | https://security-tracker.debian.org/tracker/CVE-2026-114044 
                       freerdp | CVE-2026-114045  | https://security-tracker.debian.org/tracker/CVE-2026-114045 
                       freerdp | CVE-2026-44422   | https://security-tracker.debian.org/tracker/CVE-2026-44422  
                       freerdp | CVE-2026-44420   | https://security-tracker.debian.org/tracker/CVE-2026-44420  
                       freerdp | CVE-2026-44421   | https://security-tracker.debian.org/tracker/CVE-2026-44421  
                       freerdp | CVE-2026-23732   | https://security-tracker.debian.org/tracker/CVE-2026-23732  
                       freerdp | CVE-2026-121386  | https://security-tracker.debian.org/tracker/CVE-2026-121386 
                       freerdp | CVE-2026-121392  | https://security-tracker.debian.org/tracker/CVE-2026-121392 
                       freerdp | CVE-2026-121387  | https://security-tracker.debian.org/tracker/CVE-2026-121387 
                       freerdp | CVE-2026-121399  | https://security-tracker.debian.org/tracker/CVE-2026-121399 
                       freerdp | CVE-2026-121397  | https://security-tracker.debian.org/tracker/CVE-2026-121397 
                       freerdp | CVE-2026-121398  | https://security-tracker.debian.org/tracker/CVE-2026-121398 
                       freerdp | CVE-2026-73242   | https://security-tracker.debian.org/tracker/CVE-2026-73242  
                       freerdp | CVE-2026-73241   | https://security-tracker.debian.org/tracker/CVE-2026-73241  
                       freerdp | CVE-2026-109941  | https://security-tracker.debian.org/tracker/CVE-2026-109941 
                       freerdp | CVE-2026-109942  | https://security-tracker.debian.org/tracker/CVE-2026-109942 
                       freerdp | CVE-2026-63633   | https://security-tracker.debian.org/tracker/CVE-2026-63633  
                       freerdp | CVE-2026-63652   | https://security-tracker.debian.org/tracker/CVE-2026-63652  
                       freerdp | CVE-2026-63117   | https://security-tracker.debian.org/tracker/CVE-2026-63117  
                       freerdp | CVE-2026-134763  | https://security-tracker.debian.org/tracker/CVE-2026-134763 
                       freerdp | CVE-2026-66401   | https://security-tracker.debian.org/tracker/CVE-2026-66401  
                       freerdp | CVE-2026-66402   | https://security-tracker.debian.org/tracker/CVE-2026-66402  
                       freerdp | CVE-2026-55564   | https://security-tracker.debian.org/tracker/CVE-2026-55564  
                       freerdp | CVE-2026-25959   | https://security-tracker.debian.org/tracker/CVE-2026-25959  
                       freerdp | CVE-2026-25954   | https://security-tracker.debian.org/tracker/CVE-2026-25954  
                       freerdp | CVE-2026-25952   | https://security-tracker.debian.org/tracker/CVE-2026-25952  
                       freerdp | CVE-2026-25942   | https://security-tracker.debian.org/tracker/CVE-2026-25942  
                       freerdp | CVE-2026-25955   | https://security-tracker.debian.org/tracker/CVE-2026-25955  
                       freerdp | CVE-2026-25997   | https://security-tracker.debian.org/tracker/CVE-2026-25997  
                       freerdp | CVE-2026-25953   | https://security-tracker.debian.org/tracker/CVE-2026-25953  
                       freerdp | CVE-2026-121963  | https://security-tracker.debian.org/tracker/CVE-2026-121963 
                       freerdp | CVE-2026-121955  | https://security-tracker.debian.org/tracker/CVE-2026-121955 
                       freerdp | CVE-2026-121950  | https://security-tracker.debian.org/tracker/CVE-2026-121950 
                       freerdp | CVE-2026-121957  | https://security-tracker.debian.org/tracker/CVE-2026-121957 
                       freerdp | CVE-2026-121964  | https://security-tracker.debian.org/tracker/CVE-2026-121964 
                       freerdp | CVE-2026-121956  | https://security-tracker.debian.org/tracker/CVE-2026-121956 
                       freerdp | CVE-2026-121959  | https://security-tracker.debian.org/tracker/CVE-2026-121959 
                       freerdp | CVE-2026-121961  | https://security-tracker.debian.org/tracker/CVE-2026-121961 
                       freerdp | CVE-2026-121958  | https://security-tracker.debian.org/tracker/CVE-2026-121958 
                       freerdp | CVE-2026-121962  | https://security-tracker.debian.org/tracker/CVE-2026-121962 
                       freerdp | CVE-2026-121952  | https://security-tracker.debian.org/tracker/CVE-2026-121952 
                       freerdp | CVE-2026-121953  | https://security-tracker.debian.org/tracker/CVE-2026-121953 
                       freerdp | CVE-2026-121954  | https://security-tracker.debian.org/tracker/CVE-2026-121954 
                       freerdp | CVE-2026-121960  | https://security-tracker.debian.org/tracker/CVE-2026-121960 
                    freeswitch | CVE-2026-116569  | https://security-tracker.debian.org/tracker/CVE-2026-116569 
                    freeswitch | CVE-2026-116572  | https://security-tracker.debian.org/tracker/CVE-2026-116572 
                    freeswitch | CVE-2026-116567  | https://security-tracker.debian.org/tracker/CVE-2026-116567 
                    freeswitch | CVE-2026-116571  | https://security-tracker.debian.org/tracker/CVE-2026-116571 
                    freeswitch | CVE-2026-116568  | https://security-tracker.debian.org/tracker/CVE-2026-116568 
                    freeswitch | CVE-2026-116570  | https://security-tracker.debian.org/tracker/CVE-2026-116570 
                    freeswitch | CVE-2026-49847   | https://security-tracker.debian.org/tracker/CVE-2026-49847  
                    freeswitch | CVE-2026-49843   | https://security-tracker.debian.org/tracker/CVE-2026-49843  
                    freeswitch | CVE-2026-49840   | https://security-tracker.debian.org/tracker/CVE-2026-49840  
                    freeswitch | CVE-2026-49841   | https://security-tracker.debian.org/tracker/CVE-2026-49841  
                    freeswitch | CVE-2026-49842   | https://security-tracker.debian.org/tracker/CVE-2026-49842  
                    freeswitch | CVE-2026-49848   | https://security-tracker.debian.org/tracker/CVE-2026-49848  
                    freeswitch | CVE-2026-116789  | https://security-tracker.debian.org/tracker/CVE-2026-116789 
                    freeswitch | CVE-2026-116790  | https://security-tracker.debian.org/tracker/CVE-2026-116790 
                    freeswitch | CVE-2026-116781  | https://security-tracker.debian.org/tracker/CVE-2026-116781 
                    freeswitch | CVE-2026-116786  | https://security-tracker.debian.org/tracker/CVE-2026-116786 
                    freeswitch | CVE-2026-116784  | https://security-tracker.debian.org/tracker/CVE-2026-116784 
                    freeswitch | CVE-2026-116788  | https://security-tracker.debian.org/tracker/CVE-2026-116788 
                    freeswitch | CVE-2026-116783  | https://security-tracker.debian.org/tracker/CVE-2026-116783 
                    freeswitch | CVE-2026-116785  | https://security-tracker.debian.org/tracker/CVE-2026-116785 
                    freeswitch | CVE-2026-116780  | https://security-tracker.debian.org/tracker/CVE-2026-116780 
                    freeswitch | CVE-2026-116779  | https://security-tracker.debian.org/tracker/CVE-2026-116779 
                    freeswitch | CVE-2026-116782  | https://security-tracker.debian.org/tracker/CVE-2026-116782 
                    freeswitch | CVE-2026-116787  | https://security-tracker.debian.org/tracker/CVE-2026-116787 
                    freeswitch | CVE-2026-115928  | https://security-tracker.debian.org/tracker/CVE-2026-115928 
                    freeswitch | CVE-2026-49472   | https://security-tracker.debian.org/tracker/CVE-2026-49472  
                    freeswitch | CVE-2026-49475   | https://security-tracker.debian.org/tracker/CVE-2026-49475  
                    freeswitch | CVE-2026-45771   | https://security-tracker.debian.org/tracker/CVE-2026-45771  
                           frr | CVE-2025-61101   | https://security-tracker.debian.org/tracker/CVE-2025-61101  
                           frr | CVE-2025-61107   | https://security-tracker.debian.org/tracker/CVE-2025-61107  
                           frr | CVE-2025-61105   | https://security-tracker.debian.org/tracker/CVE-2025-61105  
                           frr | CVE-2025-61106   | https://security-tracker.debian.org/tracker/CVE-2025-61106  
                           frr | CVE-2025-61103   | https://security-tracker.debian.org/tracker/CVE-2025-61103  
                           frr | CVE-2025-61104   | https://security-tracker.debian.org/tracker/CVE-2025-61104  
                           frr | CVE-2025-61100   | https://security-tracker.debian.org/tracker/CVE-2025-61100  
                           frr | CVE-2025-61102   | https://security-tracker.debian.org/tracker/CVE-2025-61102  
                           frr | CVE-2025-61099   | https://security-tracker.debian.org/tracker/CVE-2025-61099  
                           frr | CVE-2026-28532   | https://security-tracker.debian.org/tracker/CVE-2026-28532  
                           frr | CVE-2026-37458   | https://security-tracker.debian.org/tracker/CVE-2026-37458  
                gcc-bare-metal | CVE-2023-4039    | https://security-tracker.debian.org/tracker/CVE-2023-4039   
                          gdal | CVE-2026-49014   | https://security-tracker.debian.org/tracker/CVE-2026-49014  
                          gdal | CVE-2026-8088    | https://security-tracker.debian.org/tracker/CVE-2026-8088   
                          gdal | CVE-2026-8087    | https://security-tracker.debian.org/tracker/CVE-2026-8087   
                          gdal | CVE-2026-8084    | https://security-tracker.debian.org/tracker/CVE-2026-8084   
                          gdal | CVE-2026-8086    | https://security-tracker.debian.org/tracker/CVE-2026-8086   
                          gdal | CVE-2026-8212    | https://security-tracker.debian.org/tracker/CVE-2026-8212   
                          gdal | CVE-2026-8213    | https://security-tracker.debian.org/tracker/CVE-2026-8213   
                    gdk-pixbuf | CVE-2026-5201    | https://security-tracker.debian.org/tracker/CVE-2026-5201   
                        giflib | CVE-2024-45993   | https://security-tracker.debian.org/tracker/CVE-2024-45993  
                        giflib | CVE-2026-26740   | https://security-tracker.debian.org/tracker/CVE-2026-26740  
                         gnupg | CVE-2006-3082    | https://security-tracker.debian.org/tracker/CVE-2006-3082   
                         gnupg | CVE-2011-2207    | https://security-tracker.debian.org/tracker/CVE-2011-2207   
                         gnupg | CVE-2015-1606    | https://security-tracker.debian.org/tracker/CVE-2015-1606   
                         gnupg | CVE-2018-12020   | https://security-tracker.debian.org/tracker/CVE-2018-12020  
                         gnupg | CVE-2019-13050   | https://security-tracker.debian.org/tracker/CVE-2019-13050  
                         gnupg | CVE-2019-14855   | https://security-tracker.debian.org/tracker/CVE-2019-14855  
                         gnupg | CVE-2022-34903   | https://security-tracker.debian.org/tracker/CVE-2022-34903  
                         gnupg | CVE-2025-30258   | https://security-tracker.debian.org/tracker/CVE-2025-30258  
                         gnupg | CVE-2025-68973   | https://security-tracker.debian.org/tracker/CVE-2025-68973  
                         gnupg | CVE-2025-68972   | https://security-tracker.debian.org/tracker/CVE-2025-68972  
                          grpc | CVE-2026-33186   | https://security-tracker.debian.org/tracker/CVE-2026-33186  
                         grub2 | CVE-2024-2312    | https://security-tracker.debian.org/tracker/CVE-2024-2312   
                         grub2 | CVE-2025-61662   | https://security-tracker.debian.org/tracker/CVE-2025-61662  
             gst1-plugins-good | CVE-2026-46470   | https://security-tracker.debian.org/tracker/CVE-2026-46470  
             gst1-plugins-good | CVE-2026-46469   | https://security-tracker.debian.org/tracker/CVE-2026-46469  
                    gstreamer1 | CVE-2025-47183   | https://security-tracker.debian.org/tracker/CVE-2025-47183  
                    gstreamer1 | CVE-2025-3887    | https://security-tracker.debian.org/tracker/CVE-2025-3887   
                    gstreamer1 | CVE-2025-47219   | https://security-tracker.debian.org/tracker/CVE-2025-47219  
                    gstreamer1 | CVE-2025-2759    | https://security-tracker.debian.org/tracker/CVE-2025-2759   
                    gstreamer1 | CVE-2025-47808   | https://security-tracker.debian.org/tracker/CVE-2025-47808  
                    gstreamer1 | CVE-2025-47806   | https://security-tracker.debian.org/tracker/CVE-2025-47806  
                    gstreamer1 | CVE-2025-47807   | https://security-tracker.debian.org/tracker/CVE-2025-47807  
                    gstreamer1 | CVE-2026-73433   | https://security-tracker.debian.org/tracker/CVE-2026-73433  
                    gstreamer1 | CVE-2026-73434   | https://security-tracker.debian.org/tracker/CVE-2026-73434  
                    gstreamer1 | CVE-2026-1940    | https://security-tracker.debian.org/tracker/CVE-2026-1940   
                    gstreamer1 | CVE-2026-2921    | https://security-tracker.debian.org/tracker/CVE-2026-2921   
                    gstreamer1 | CVE-2026-2923    | https://security-tracker.debian.org/tracker/CVE-2026-2923   
                    gstreamer1 | CVE-2026-2920    | https://security-tracker.debian.org/tracker/CVE-2026-2920   
                    gstreamer1 | CVE-2026-2922    | https://security-tracker.debian.org/tracker/CVE-2026-2922   
                    gstreamer1 | CVE-2026-18299   | https://security-tracker.debian.org/tracker/CVE-2026-18299  
                    gstreamer1 | CVE-2026-18297   | https://security-tracker.debian.org/tracker/CVE-2026-18297  
                    gstreamer1 | CVE-2026-18296   | https://security-tracker.debian.org/tracker/CVE-2026-18296  
                    gstreamer1 | CVE-2026-18298   | https://security-tracker.debian.org/tracker/CVE-2026-18298  
                    gstreamer1 | CVE-2026-18295   | https://security-tracker.debian.org/tracker/CVE-2026-18295  
                    gstreamer1 | CVE-2026-3081    | https://security-tracker.debian.org/tracker/CVE-2026-3081   
                    gstreamer1 | CVE-2026-3084    | https://security-tracker.debian.org/tracker/CVE-2026-3084   
                    gstreamer1 | CVE-2026-3085    | https://security-tracker.debian.org/tracker/CVE-2026-3085   
                    gstreamer1 | CVE-2026-3083    | https://security-tracker.debian.org/tracker/CVE-2026-3083   
                    gstreamer1 | CVE-2026-3086    | https://security-tracker.debian.org/tracker/CVE-2026-3086   
                    gstreamer1 | CVE-2026-3082    | https://security-tracker.debian.org/tracker/CVE-2026-3082   
                          gzip | CVE-2026-41991   | https://security-tracker.debian.org/tracker/CVE-2026-41991  
                          gzip | CVE-2026-41992   | https://security-tracker.debian.org/tracker/CVE-2026-41992  
                       haproxy | CVE-2026-33555   | https://security-tracker.debian.org/tracker/CVE-2026-33555  
                      harfbuzz | CVE-2026-22693   | https://security-tracker.debian.org/tracker/CVE-2026-22693  
                         hplip | CVE-2025-43023   | https://security-tracker.debian.org/tracker/CVE-2025-43023  
                         hplip | CVE-2026-91101   | https://security-tracker.debian.org/tracker/CVE-2026-91101  
                         hplip | CVE-2026-91102   | https://security-tracker.debian.org/tracker/CVE-2026-91102  
                         hplip | CVE-2026-91105   | https://security-tracker.debian.org/tracker/CVE-2026-91105  
                         hplip | CVE-2026-91106   | https://security-tracker.debian.org/tracker/CVE-2026-91106  
                         hplip | CVE-2026-91103   | https://security-tracker.debian.org/tracker/CVE-2026-91103  
                         hplip | CVE-2026-91104   | https://security-tracker.debian.org/tracker/CVE-2026-91104  
                         hplip | CVE-2026-91100   | https://security-tracker.debian.org/tracker/CVE-2026-91100  
                         hplip | CVE-2026-91099   | https://security-tracker.debian.org/tracker/CVE-2026-91099  
                         hplip | CVE-2026-91098   | https://security-tracker.debian.org/tracker/CVE-2026-91098  
                         hplip | CVE-2026-91097   | https://security-tracker.debian.org/tracker/CVE-2026-91097  
                         hplip | CVE-2026-8632    | https://security-tracker.debian.org/tracker/CVE-2026-8632   
                         hplip | CVE-2026-8631    | https://security-tracker.debian.org/tracker/CVE-2026-8631   
                   imagemagick | CVE-2017-5506    | https://security-tracker.debian.org/tracker/CVE-2017-5506   
                         janet | CVE-2026-2240    | https://security-tracker.debian.org/tracker/CVE-2026-2240   
                         janet | CVE-2026-2242    | https://security-tracker.debian.org/tracker/CVE-2026-2242   
                         janet | CVE-2026-2241    | https://security-tracker.debian.org/tracker/CVE-2026-2241   
                         janet | CVE-2026-2869    | https://security-tracker.debian.org/tracker/CVE-2026-2869   
                         jhead | CVE-2025-44906   | https://security-tracker.debian.org/tracker/CVE-2025-44906  
                            jq | CVE-2026-43895   | https://security-tracker.debian.org/tracker/CVE-2026-43895  
                            jq | CVE-2026-47770   | https://security-tracker.debian.org/tracker/CVE-2026-47770  
                         libao | CVE-2017-11548   | https://security-tracker.debian.org/tracker/CVE-2017-11548  
                       libbson | CVE-2024-6381    | https://security-tracker.debian.org/tracker/CVE-2024-6381   
                       libbson | CVE-2025-0755    | https://security-tracker.debian.org/tracker/CVE-2025-0755   
                       libcdio | CVE-2024-36600   | https://security-tracker.debian.org/tracker/CVE-2024-36600  
                       libcoap | CVE-2026-29013   | https://security-tracker.debian.org/tracker/CVE-2026-29013  
                  libfreeimage | CVE-2019-12212   | https://security-tracker.debian.org/tracker/CVE-2019-12212  
                  libfreeimage | CVE-2019-12214   | https://security-tracker.debian.org/tracker/CVE-2019-12214  
                  libfreeimage | CVE-2020-21428   | https://security-tracker.debian.org/tracker/CVE-2020-21428  
                  libfreeimage | CVE-2020-21427   | https://security-tracker.debian.org/tracker/CVE-2020-21427  
                  libfreeimage | CVE-2020-21426   | https://security-tracker.debian.org/tracker/CVE-2020-21426  
                  libfreeimage | CVE-2023-47993   | https://security-tracker.debian.org/tracker/CVE-2023-47993  
                  libfreeimage | CVE-2023-47996   | https://security-tracker.debian.org/tracker/CVE-2023-47996  
                  libfreeimage | CVE-2023-47992   | https://security-tracker.debian.org/tracker/CVE-2023-47992  
                  libfreeimage | CVE-2023-47994   | https://security-tracker.debian.org/tracker/CVE-2023-47994  
                  libfreeimage | CVE-2024-31570   | https://security-tracker.debian.org/tracker/CVE-2024-31570  
                  libfreeimage | CVE-2025-70968   | https://security-tracker.debian.org/tracker/CVE-2025-70968  
                  libfreeimage | CVE-2025-65803   | https://security-tracker.debian.org/tracker/CVE-2025-65803  
                      libglib2 | CVE-2025-14512   | https://security-tracker.debian.org/tracker/CVE-2025-14512  
                      libglib2 | CVE-2025-13601   | https://security-tracker.debian.org/tracker/CVE-2025-13601  
                      libglib2 | CVE-2025-4056    | https://security-tracker.debian.org/tracker/CVE-2025-4056   
                      libglib2 | CVE-2026-58012   | https://security-tracker.debian.org/tracker/CVE-2026-58012  
                      libglib2 | CVE-2026-58011   | https://security-tracker.debian.org/tracker/CVE-2026-58011  
                      libglib2 | CVE-2026-58010   | https://security-tracker.debian.org/tracker/CVE-2026-58010  
                      libglib2 | CVE-2026-58015   | https://security-tracker.debian.org/tracker/CVE-2026-58015  
                      libglib2 | CVE-2026-58013   | https://security-tracker.debian.org/tracker/CVE-2026-58013  
                      libglib2 | CVE-2026-58014   | https://security-tracker.debian.org/tracker/CVE-2026-58014  
            libglib2-bootstrap | CVE-2025-14512   | https://security-tracker.debian.org/tracker/CVE-2025-14512  
            libglib2-bootstrap | CVE-2025-13601   | https://security-tracker.debian.org/tracker/CVE-2025-13601  
            libglib2-bootstrap | CVE-2025-14087   | https://security-tracker.debian.org/tracker/CVE-2025-14087  
            libglib2-bootstrap | CVE-2025-6052    | https://security-tracker.debian.org/tracker/CVE-2025-6052   
            libglib2-bootstrap | CVE-2025-4056    | https://security-tracker.debian.org/tracker/CVE-2025-4056   
            libglib2-bootstrap | CVE-2026-58012   | https://security-tracker.debian.org/tracker/CVE-2026-58012  
            libglib2-bootstrap | CVE-2026-58011   | https://security-tracker.debian.org/tracker/CVE-2026-58011  
            libglib2-bootstrap | CVE-2026-58010   | https://security-tracker.debian.org/tracker/CVE-2026-58010  
            libglib2-bootstrap | CVE-2026-58015   | https://security-tracker.debian.org/tracker/CVE-2026-58015  
            libglib2-bootstrap | CVE-2026-58016   | https://security-tracker.debian.org/tracker/CVE-2026-58016  
            libglib2-bootstrap | CVE-2026-58013   | https://security-tracker.debian.org/tracker/CVE-2026-58013  
            libglib2-bootstrap | CVE-2026-58014   | https://security-tracker.debian.org/tracker/CVE-2026-58014  
                       libgtk2 | CVE-2014-1949    | https://security-tracker.debian.org/tracker/CVE-2014-1949   
                        libidn | CVE-2026-57053   | https://security-tracker.debian.org/tracker/CVE-2026-57053  
                       libkrb5 | CVE-2026-40355   | https://security-tracker.debian.org/tracker/CVE-2026-40355  
                       libkrb5 | CVE-2026-40356   | https://security-tracker.debian.org/tracker/CVE-2026-40356  
                        libmad | CVE-2018-7263    | https://security-tracker.debian.org/tracker/CVE-2018-7263   
                      libpjsip | CVE-2026-57163   | https://security-tracker.debian.org/tracker/CVE-2026-57163  
                      libpjsip | CVE-2026-57162   | https://security-tracker.debian.org/tracker/CVE-2026-57162  
                      libpjsip | CVE-2026-57160   | https://security-tracker.debian.org/tracker/CVE-2026-57160  
                      libpjsip | CVE-2026-57164   | https://security-tracker.debian.org/tracker/CVE-2026-57164  
                      libpjsip | CVE-2026-57161   | https://security-tracker.debian.org/tracker/CVE-2026-57161  
                      libpjsip | CVE-2026-57166   | https://security-tracker.debian.org/tracker/CVE-2026-57166  
                      libpjsip | CVE-2026-57159   | https://security-tracker.debian.org/tracker/CVE-2026-57159  
                      libpjsip | CVE-2026-57165   | https://security-tracker.debian.org/tracker/CVE-2026-57165  
                      libpjsip | CVE-2026-84975   | https://security-tracker.debian.org/tracker/CVE-2026-84975  
                      libpjsip | CVE-2026-77396   | https://security-tracker.debian.org/tracker/CVE-2026-77396  
                      libplist | CVE-2017-5834    | https://security-tracker.debian.org/tracker/CVE-2017-5834   
                      libplist | CVE-2017-5836    | https://security-tracker.debian.org/tracker/CVE-2017-5836   
                      libplist | CVE-2017-5835    | https://security-tracker.debian.org/tracker/CVE-2017-5835   
                        libraw | CVE-2026-5342    | https://security-tracker.debian.org/tracker/CVE-2026-5342   
                        libraw | CVE-2026-5318    | https://security-tracker.debian.org/tracker/CVE-2026-5318   
                    libsndfile | CVE-2024-50613   | https://security-tracker.debian.org/tracker/CVE-2024-50613  
                    libsndfile | CVE-2025-52194   | https://security-tracker.debian.org/tracker/CVE-2025-52194  
                    libsndfile | CVE-2025-56226   | https://security-tracker.debian.org/tracker/CVE-2025-56226  
                    libsndfile | CVE-2026-37555   | https://security-tracker.debian.org/tracker/CVE-2026-37555  
                       libsolv | CVE-2026-9150    | https://security-tracker.debian.org/tracker/CVE-2026-9150   
                       libsolv | CVE-2026-9149    | https://security-tracker.debian.org/tracker/CVE-2026-9149   
                       libsoup | CVE-2026-102560  | https://security-tracker.debian.org/tracker/CVE-2026-102560 
                       libsoup | CVE-2026-102558  | https://security-tracker.debian.org/tracker/CVE-2026-102558 
                       libsoup | CVE-2026-102555  | https://security-tracker.debian.org/tracker/CVE-2026-102555 
                       libsoup | CVE-2026-102556  | https://security-tracker.debian.org/tracker/CVE-2026-102556 
                       libsoup | CVE-2026-102559  | https://security-tracker.debian.org/tracker/CVE-2026-102559 
                       libsoup | CVE-2026-102557  | https://security-tracker.debian.org/tracker/CVE-2026-102557 
                        libssh | CVE-2025-14821   | https://security-tracker.debian.org/tracker/CVE-2025-14821  
                       libssh2 | CVE-2026-58051   | https://security-tracker.debian.org/tracker/CVE-2026-58051  
                       libssh2 | CVE-2026-58050   | https://security-tracker.debian.org/tracker/CVE-2026-58050  
                    libtorrent | CVE-2009-1760    | https://security-tracker.debian.org/tracker/CVE-2009-1760   
                    libtorrent | CVE-2016-5301    | https://security-tracker.debian.org/tracker/CVE-2016-5301   
                        libucl | CVE-2025-6499    | https://security-tracker.debian.org/tracker/CVE-2025-6499   
                        libucl | CVE-2026-0708    | https://security-tracker.debian.org/tracker/CVE-2026-0708   
                       libvips | CVE-2026-35590   | https://security-tracker.debian.org/tracker/CVE-2026-35590  
                       libvips | CVE-2026-35591   | https://security-tracker.debian.org/tracker/CVE-2026-35591  
                       libvips | CVE-2026-3146    | https://security-tracker.debian.org/tracker/CVE-2026-3146   
                       libvips | CVE-2026-3147    | https://security-tracker.debian.org/tracker/CVE-2026-3147   
                       libvips | CVE-2026-3145    | https://security-tracker.debian.org/tracker/CVE-2026-3145   
                       libvips | CVE-2026-33328   | https://security-tracker.debian.org/tracker/CVE-2026-33328  
                       libvips | CVE-2026-33327   | https://security-tracker.debian.org/tracker/CVE-2026-33327  
                       libvips | CVE-2026-2913    | https://security-tracker.debian.org/tracker/CVE-2026-2913   
                       libvirt | CVE-2024-2496    | https://security-tracker.debian.org/tracker/CVE-2024-2496   
                         lrzip | CVE-2025-9396    | https://security-tracker.debian.org/tracker/CVE-2025-9396   
                         lrzip | CVE-2025-15570   | https://security-tracker.debian.org/tracker/CVE-2025-15570  
                         lrzip | CVE-2025-15571   | https://security-tracker.debian.org/tracker/CVE-2025-15571  
                           lua | CVE-2014-5461    | https://security-tracker.debian.org/tracker/CVE-2014-5461   
                           lua | CVE-2021-43519   | https://security-tracker.debian.org/tracker/CVE-2021-43519  
                           lxc | CVE-2026-39402   | https://security-tracker.debian.org/tracker/CVE-2026-39402  
                       mariadb | CVE-2026-97380   | https://security-tracker.debian.org/tracker/CVE-2026-97380  
                       mariadb | CVE-2026-92262   | https://security-tracker.debian.org/tracker/CVE-2026-92262  
                       mariadb | CVE-2026-85745   | https://security-tracker.debian.org/tracker/CVE-2026-85745  
                       mariadb | CVE-2026-85746   | https://security-tracker.debian.org/tracker/CVE-2026-85746  
                       mariadb | CVE-2026-85985   | https://security-tracker.debian.org/tracker/CVE-2026-85985  
                       mariadb | CVE-2026-86047   | https://security-tracker.debian.org/tracker/CVE-2026-86047  
                       mariadb | CVE-2026-107822  | https://security-tracker.debian.org/tracker/CVE-2026-107822 
                       mariadb | CVE-2026-107823  | https://security-tracker.debian.org/tracker/CVE-2026-107823 
                       mariadb | CVE-2026-107814  | https://security-tracker.debian.org/tracker/CVE-2026-107814 
                       mariadb | CVE-2026-107816  | https://security-tracker.debian.org/tracker/CVE-2026-107816 
                       mariadb | CVE-2026-107818  | https://security-tracker.debian.org/tracker/CVE-2026-107818 
                       mariadb | CVE-2026-107817  | https://security-tracker.debian.org/tracker/CVE-2026-107817 
                       mariadb | CVE-2026-107815  | https://security-tracker.debian.org/tracker/CVE-2026-107815 
                       mariadb | CVE-2026-107821  | https://security-tracker.debian.org/tracker/CVE-2026-107821 
                mesa3d-headers | CVE-2026-40393   | https://security-tracker.debian.org/tracker/CVE-2026-40393  
                   micropython | CVE-2024-8947    | https://security-tracker.debian.org/tracker/CVE-2024-8947   
                   micropython | CVE-2026-1998    | https://security-tracker.debian.org/tracker/CVE-2026-1998   
                      minetest | CVE-2026-41196   | https://security-tracker.debian.org/tracker/CVE-2026-41196  
                      minidlna | CVE-2023-47430   | https://security-tracker.debian.org/tracker/CVE-2023-47430  
                  modsecurity2 | CVE-2026-52747   | https://security-tracker.debian.org/tracker/CVE-2026-52747  
                  modsecurity2 | CVE-2026-30923   | https://security-tracker.debian.org/tracker/CVE-2026-30923  
                         mp4v2 | CVE-2023-33719   | https://security-tracker.debian.org/tracker/CVE-2023-33719  
                         mp4v2 | CVE-2023-33716   | https://security-tracker.debian.org/tracker/CVE-2023-33716  
                          mutt | CVE-2011-1429    | https://security-tracker.debian.org/tracker/CVE-2011-1429   
                       netdata | CVE-2025-71385   | https://security-tracker.debian.org/tracker/CVE-2025-71385  
                       nghttp2 | CVE-2026-58055   | https://security-tracker.debian.org/tracker/CVE-2026-58055  
                          nmap | CVE-2026-58058   | https://security-tracker.debian.org/tracker/CVE-2026-58058  
                          ogre | CVE-2025-11017   | https://security-tracker.debian.org/tracker/CVE-2025-11017  
                          ogre | CVE-2025-11014   | https://security-tracker.debian.org/tracker/CVE-2025-11014  
                    open-iscsi | CVE-2020-13987   | https://security-tracker.debian.org/tracker/CVE-2020-13987  
                       opencv3 | CVE-2019-15939   | https://security-tracker.debian.org/tracker/CVE-2019-15939  
                       opencv3 | CVE-2019-19624   | https://security-tracker.debian.org/tracker/CVE-2019-19624  
                       opencv3 | CVE-2019-14493   | https://security-tracker.debian.org/tracker/CVE-2019-14493  
                openfpgaloader | CVE-2026-35170   | https://security-tracker.debian.org/tracker/CVE-2026-35170  
                openfpgaloader | CVE-2026-35176   | https://security-tracker.debian.org/tracker/CVE-2026-35176  
                       openssh | CVE-2007-2768    | https://security-tracker.debian.org/tracker/CVE-2007-2768   
                       openssh | CVE-2008-3844    | https://security-tracker.debian.org/tracker/CVE-2008-3844   
                       openssh | CVE-2023-51767   | https://security-tracker.debian.org/tracker/CVE-2023-51767  
                       openssh | CVE-2026-106587  | https://security-tracker.debian.org/tracker/CVE-2026-106587 
                       openssh | CVE-2026-106582  | https://security-tracker.debian.org/tracker/CVE-2026-106582 
                       openssh | CVE-2026-106584  | https://security-tracker.debian.org/tracker/CVE-2026-106584 
                       openssh | CVE-2026-106553  | https://security-tracker.debian.org/tracker/CVE-2026-106553 
                       openssh | CVE-2026-106555  | https://security-tracker.debian.org/tracker/CVE-2026-106555 
                       openssh | CVE-2026-106585  | https://security-tracker.debian.org/tracker/CVE-2026-106585 
                       openssh | CVE-2026-106552  | https://security-tracker.debian.org/tracker/CVE-2026-106552 
                       openssh | CVE-2026-106586  | https://security-tracker.debian.org/tracker/CVE-2026-106586 
                      openswan | CVE-2019-10155   | https://security-tracker.debian.org/tracker/CVE-2019-10155  
                   openvmtools | CVE-2014-4199    | https://security-tracker.debian.org/tracker/CVE-2014-4199   
                   openvmtools | CVE-2014-4200    | https://security-tracker.debian.org/tracker/CVE-2014-4200   
                   openvmtools | CVE-2022-31693   | https://security-tracker.debian.org/tracker/CVE-2022-31693  
                   openvmtools | CVE-2022-22943   | https://security-tracker.debian.org/tracker/CVE-2022-22943  
                   openvmtools | CVE-2023-20867   | https://security-tracker.debian.org/tracker/CVE-2023-20867  
                   openvmtools | CVE-2023-20900   | https://security-tracker.debian.org/tracker/CVE-2023-20900  
                   openvmtools | CVE-2023-34057   | https://security-tracker.debian.org/tracker/CVE-2023-34057  
                   openvmtools | CVE-2023-34058   | https://security-tracker.debian.org/tracker/CVE-2023-34058  
                         p7zip | CVE-2017-17969   | https://security-tracker.debian.org/tracker/CVE-2017-17969  
                         p7zip | CVE-2018-5996    | https://security-tracker.debian.org/tracker/CVE-2018-5996   
                        parsec | CVE-2018-6651    | https://security-tracker.debian.org/tracker/CVE-2018-6651   
                        parsec | CVE-2023-37250   | https://security-tracker.debian.org/tracker/CVE-2023-37250  
       perl-lwp-protocol-https | CVE-2014-3230    | https://security-tracker.debian.org/tracker/CVE-2014-3230   
                           php | CVE-2007-3205    | https://security-tracker.debian.org/tracker/CVE-2007-3205   
                       proftpd | CVE-2026-53994   | https://security-tracker.debian.org/tracker/CVE-2026-53994  
                       proftpd | CVE-2026-35025   | https://security-tracker.debian.org/tracker/CVE-2026-35025  
                       proftpd | CVE-2026-63091   | https://security-tracker.debian.org/tracker/CVE-2026-63091  
                       proftpd | CVE-2026-63090   | https://security-tracker.debian.org/tracker/CVE-2026-63090  
                       prosody | CVE-2026-43506   | https://security-tracker.debian.org/tracker/CVE-2026-43506  
                       prosody | CVE-2026-43504   | https://security-tracker.debian.org/tracker/CVE-2026-43504  
                       prosody | CVE-2026-43505   | https://security-tracker.debian.org/tracker/CVE-2026-43505  
                       prosody | CVE-2026-43507   | https://security-tracker.debian.org/tracker/CVE-2026-43507  
                      protobuf | CVE-2026-0994    | https://security-tracker.debian.org/tracker/CVE-2026-0994   
                proxychains-ng | CVE-2025-34451   | https://security-tracker.debian.org/tracker/CVE-2025-34451  
                python-aiohttp | CVE-2025-69228   | https://security-tracker.debian.org/tracker/CVE-2025-69228  
                python-aiohttp | CVE-2025-69230   | https://security-tracker.debian.org/tracker/CVE-2025-69230  
                python-aiohttp | CVE-2025-69227   | https://security-tracker.debian.org/tracker/CVE-2025-69227  
                python-aiohttp | CVE-2025-69229   | https://security-tracker.debian.org/tracker/CVE-2025-69229  
                python-aiohttp | CVE-2025-69226   | https://security-tracker.debian.org/tracker/CVE-2025-69226  
                python-aiohttp | CVE-2025-69223   | https://security-tracker.debian.org/tracker/CVE-2025-69223  
                python-aiohttp | CVE-2025-69224   | https://security-tracker.debian.org/tracker/CVE-2025-69224  
                python-aiohttp | CVE-2025-69225   | https://security-tracker.debian.org/tracker/CVE-2025-69225  
                python-aiohttp | CVE-2026-47265   | https://security-tracker.debian.org/tracker/CVE-2026-47265  
                python-aiohttp | CVE-2026-69243   | https://security-tracker.debian.org/tracker/CVE-2026-69243  
                python-aiohttp | CVE-2026-69244   | https://security-tracker.debian.org/tracker/CVE-2026-69244  
                python-aiohttp | CVE-2026-111063  | https://security-tracker.debian.org/tracker/CVE-2026-111063 
                python-aiohttp | CVE-2026-111065  | https://security-tracker.debian.org/tracker/CVE-2026-111065 
                python-aiohttp | CVE-2026-111064  | https://security-tracker.debian.org/tracker/CVE-2026-111064 
                python-aiohttp | CVE-2026-111066  | https://security-tracker.debian.org/tracker/CVE-2026-111066 
                python-aiohttp | CVE-2026-22815   | https://security-tracker.debian.org/tracker/CVE-2026-22815  
                python-aiohttp | CVE-2026-54280   | https://security-tracker.debian.org/tracker/CVE-2026-54280  
                python-aiohttp | CVE-2026-54274   | https://security-tracker.debian.org/tracker/CVE-2026-54274  
                python-aiohttp | CVE-2026-54273   | https://security-tracker.debian.org/tracker/CVE-2026-54273  
                python-aiohttp | CVE-2026-54279   | https://security-tracker.debian.org/tracker/CVE-2026-54279  
                python-aiohttp | CVE-2026-54277   | https://security-tracker.debian.org/tracker/CVE-2026-54277  
                python-aiohttp | CVE-2026-54275   | https://security-tracker.debian.org/tracker/CVE-2026-54275  
                python-aiohttp | CVE-2026-54276   | https://security-tracker.debian.org/tracker/CVE-2026-54276  
                python-aiohttp | CVE-2026-54278   | https://security-tracker.debian.org/tracker/CVE-2026-54278  
                python-aiohttp | CVE-2026-128126  | https://security-tracker.debian.org/tracker/CVE-2026-128126 
                python-aiohttp | CVE-2026-128132  | https://security-tracker.debian.org/tracker/CVE-2026-128132 
                python-aiohttp | CVE-2026-128127  | https://security-tracker.debian.org/tracker/CVE-2026-128127 
                python-aiohttp | CVE-2026-128129  | https://security-tracker.debian.org/tracker/CVE-2026-128129 
                python-aiohttp | CVE-2026-128124  | https://security-tracker.debian.org/tracker/CVE-2026-128124 
                python-aiohttp | CVE-2026-128125  | https://security-tracker.debian.org/tracker/CVE-2026-128125 
                python-aiohttp | CVE-2026-111749  | https://security-tracker.debian.org/tracker/CVE-2026-111749 
                python-aiohttp | CVE-2026-111750  | https://security-tracker.debian.org/tracker/CVE-2026-111750 
                python-aiohttp | CVE-2026-111748  | https://security-tracker.debian.org/tracker/CVE-2026-111748 
                python-aiohttp | CVE-2026-34516   | https://security-tracker.debian.org/tracker/CVE-2026-34516  
                python-aiohttp | CVE-2026-34514   | https://security-tracker.debian.org/tracker/CVE-2026-34514  
                python-aiohttp | CVE-2026-34519   | https://security-tracker.debian.org/tracker/CVE-2026-34519  
                python-aiohttp | CVE-2026-34520   | https://security-tracker.debian.org/tracker/CVE-2026-34520  
                python-aiohttp | CVE-2026-34513   | https://security-tracker.debian.org/tracker/CVE-2026-34513  
                python-aiohttp | CVE-2026-34517   | https://security-tracker.debian.org/tracker/CVE-2026-34517  
                python-aiohttp | CVE-2026-34525   | https://security-tracker.debian.org/tracker/CVE-2026-34525  
                python-aiohttp | CVE-2026-34518   | https://security-tracker.debian.org/tracker/CVE-2026-34518  
                python-aiohttp | CVE-2026-34515   | https://security-tracker.debian.org/tracker/CVE-2026-34515  
                python-aiohttp | CVE-2026-123817  | https://security-tracker.debian.org/tracker/CVE-2026-123817 
                python-aiohttp | CVE-2026-34993   | https://security-tracker.debian.org/tracker/CVE-2026-34993  
                python-aiohttp | CVE-2026-50269   | https://security-tracker.debian.org/tracker/CVE-2026-50269  
               python-asyncssh | CVE-2026-45309   | https://security-tracker.debian.org/tracker/CVE-2026-45309  
           python-cryptography | CVE-2026-26007   | https://security-tracker.debian.org/tracker/CVE-2026-26007  
                 python-dotenv | CVE-2026-28684   | https://security-tracker.debian.org/tracker/CVE-2026-28684  
                  python-ecdsa | CVE-2026-33936   | https://security-tracker.debian.org/tracker/CVE-2026-33936  
               python-httplib2 | CVE-2026-59939   | https://security-tracker.debian.org/tracker/CVE-2026-59939  
                   python-lxml | CVE-2026-41066   | https://security-tracker.debian.org/tracker/CVE-2026-41066  
                   python-mako | CVE-2026-41205   | https://security-tracker.debian.org/tracker/CVE-2026-41205  
              python-multipart | CVE-2026-53538   | https://security-tracker.debian.org/tracker/CVE-2026-53538  
              python-multipart | CVE-2026-53540   | https://security-tracker.debian.org/tracker/CVE-2026-53540  
              python-multipart | CVE-2026-53539   | https://security-tracker.debian.org/tracker/CVE-2026-53539  
              python-multipart | CVE-2026-53537   | https://security-tracker.debian.org/tracker/CVE-2026-53537  
              python-multipart | CVE-2026-40347   | https://security-tracker.debian.org/tracker/CVE-2026-40347  
                 python-pillow | CVE-2026-96778   | https://security-tracker.debian.org/tracker/CVE-2026-96778  
                 python-pillow | CVE-2026-54059   | https://security-tracker.debian.org/tracker/CVE-2026-54059  
                 python-pillow | CVE-2026-54058   | https://security-tracker.debian.org/tracker/CVE-2026-54058  
                 python-pillow | CVE-2026-54060   | https://security-tracker.debian.org/tracker/CVE-2026-54060  
                 python-pillow | CVE-2026-96640   | https://security-tracker.debian.org/tracker/CVE-2026-96640  
                 python-pillow | CVE-2026-96642   | https://security-tracker.debian.org/tracker/CVE-2026-96642  
                 python-pillow | CVE-2026-96637   | https://security-tracker.debian.org/tracker/CVE-2026-96637  
                 python-pillow | CVE-2026-96643   | https://security-tracker.debian.org/tracker/CVE-2026-96643  
                 python-pillow | CVE-2026-96644   | https://security-tracker.debian.org/tracker/CVE-2026-96644  
                 python-pillow | CVE-2026-96638   | https://security-tracker.debian.org/tracker/CVE-2026-96638  
                 python-pillow | CVE-2026-96641   | https://security-tracker.debian.org/tracker/CVE-2026-96641  
                 python-pillow | CVE-2026-96639   | https://security-tracker.debian.org/tracker/CVE-2026-96639  
                 python-pillow | CVE-2026-96636   | https://security-tracker.debian.org/tracker/CVE-2026-96636  
                 python-pillow | CVE-2026-112895  | https://security-tracker.debian.org/tracker/CVE-2026-112895 
                 python-pillow | CVE-2026-112898  | https://security-tracker.debian.org/tracker/CVE-2026-112898 
                 python-pillow | CVE-2026-112899  | https://security-tracker.debian.org/tracker/CVE-2026-112899 
                 python-pillow | CVE-2026-112896  | https://security-tracker.debian.org/tracker/CVE-2026-112896 
                 python-pillow | CVE-2026-112897  | https://security-tracker.debian.org/tracker/CVE-2026-112897 
                 python-pillow | CVE-2026-112894  | https://security-tracker.debian.org/tracker/CVE-2026-112894 
                 python-pillow | CVE-2026-112891  | https://security-tracker.debian.org/tracker/CVE-2026-112891 
                 python-pillow | CVE-2026-112893  | https://security-tracker.debian.org/tracker/CVE-2026-112893 
                 python-pillow | CVE-2026-112892  | https://security-tracker.debian.org/tracker/CVE-2026-112892 
                 python-pillow | CVE-2026-112400  | https://security-tracker.debian.org/tracker/CVE-2026-112400 
                 python-pillow | CVE-2026-112403  | https://security-tracker.debian.org/tracker/CVE-2026-112403 
                 python-pillow | CVE-2026-112401  | https://security-tracker.debian.org/tracker/CVE-2026-112401 
                 python-pillow | CVE-2026-112406  | https://security-tracker.debian.org/tracker/CVE-2026-112406 
                 python-pillow | CVE-2026-112404  | https://security-tracker.debian.org/tracker/CVE-2026-112404 
                 python-pillow | CVE-2026-112402  | https://security-tracker.debian.org/tracker/CVE-2026-112402 
                 python-pillow | CVE-2026-55379   | https://security-tracker.debian.org/tracker/CVE-2026-55379  
                 python-pillow | CVE-2026-55380   | https://security-tracker.debian.org/tracker/CVE-2026-55380  
                 python-pillow | CVE-2026-112390  | https://security-tracker.debian.org/tracker/CVE-2026-112390 
                 python-pillow | CVE-2026-112397  | https://security-tracker.debian.org/tracker/CVE-2026-112397 
                 python-pillow | CVE-2026-112392  | https://security-tracker.debian.org/tracker/CVE-2026-112392 
                 python-pillow | CVE-2026-112393  | https://security-tracker.debian.org/tracker/CVE-2026-112393 
                 python-pillow | CVE-2026-112399  | https://security-tracker.debian.org/tracker/CVE-2026-112399 
                 python-pillow | CVE-2026-112394  | https://security-tracker.debian.org/tracker/CVE-2026-112394 
                 python-pillow | CVE-2026-112391  | https://security-tracker.debian.org/tracker/CVE-2026-112391 
                 python-pillow | CVE-2026-112395  | https://security-tracker.debian.org/tracker/CVE-2026-112395 
                 python-pillow | CVE-2026-112398  | https://security-tracker.debian.org/tracker/CVE-2026-112398 
                 python-pillow | CVE-2026-59199   | https://security-tracker.debian.org/tracker/CVE-2026-59199  
                 python-pillow | CVE-2026-59198   | https://security-tracker.debian.org/tracker/CVE-2026-59198  
                 python-pillow | CVE-2026-59197   | https://security-tracker.debian.org/tracker/CVE-2026-59197  
                 python-pillow | CVE-2026-40192   | https://security-tracker.debian.org/tracker/CVE-2026-40192  
                 python-pillow | CVE-2026-112902  | https://security-tracker.debian.org/tracker/CVE-2026-112902 
                 python-pillow | CVE-2026-112901  | https://security-tracker.debian.org/tracker/CVE-2026-112901 
                 python-pillow | CVE-2026-112900  | https://security-tracker.debian.org/tracker/CVE-2026-112900 
                 python-pillow | CVE-2026-55798   | https://security-tracker.debian.org/tracker/CVE-2026-55798  
                 python-pillow | CVE-2026-42311   | https://security-tracker.debian.org/tracker/CVE-2026-42311  
                 python-pillow | CVE-2026-42310   | https://security-tracker.debian.org/tracker/CVE-2026-42310  
                 python-pillow | CVE-2026-42308   | https://security-tracker.debian.org/tracker/CVE-2026-42308  
                 python-pillow | CVE-2026-25990   | https://security-tracker.debian.org/tracker/CVE-2026-25990  
                 python-pillow | CVE-2026-59200   | https://security-tracker.debian.org/tracker/CVE-2026-59200  
                 python-pillow | CVE-2026-59205   | https://security-tracker.debian.org/tracker/CVE-2026-59205  
                 python-pillow | CVE-2026-59204   | https://security-tracker.debian.org/tracker/CVE-2026-59204  
                     python-py | CVE-2022-42969   | https://security-tracker.debian.org/tracker/CVE-2022-42969  
                  python-pyjwt | CVE-2026-102275  | https://security-tracker.debian.org/tracker/CVE-2026-102275 
                  python-pyjwt | CVE-2026-102271  | https://security-tracker.debian.org/tracker/CVE-2026-102271 
                  python-pyjwt | CVE-2026-102274  | https://security-tracker.debian.org/tracker/CVE-2026-102274 
                  python-pyjwt | CVE-2026-102269  | https://security-tracker.debian.org/tracker/CVE-2026-102269 
                  python-pyjwt | CVE-2026-102268  | https://security-tracker.debian.org/tracker/CVE-2026-102268 
                  python-pyjwt | CVE-2026-102267  | https://security-tracker.debian.org/tracker/CVE-2026-102267 
                  python-pyjwt | CVE-2026-102270  | https://security-tracker.debian.org/tracker/CVE-2026-102270 
                  python-pyjwt | CVE-2026-48522   | https://security-tracker.debian.org/tracker/CVE-2026-48522  
                  python-pyjwt | CVE-2026-48524   | https://security-tracker.debian.org/tracker/CVE-2026-48524  
                  python-pyjwt | CVE-2026-48526   | https://security-tracker.debian.org/tracker/CVE-2026-48526  
                  python-pyjwt | CVE-2026-48525   | https://security-tracker.debian.org/tracker/CVE-2026-48525  
                  python-pyjwt | CVE-2026-48523   | https://security-tracker.debian.org/tracker/CVE-2026-48523  
                  python-pyjwt | CVE-2026-103001  | https://security-tracker.debian.org/tracker/CVE-2026-103001 
                  python-pyjwt | CVE-2026-101917  | https://security-tracker.debian.org/tracker/CVE-2026-101917 
                  python-pyjwt | CVE-2026-101918  | https://security-tracker.debian.org/tracker/CVE-2026-101918 
              python-starlette | CVE-2026-48818   | https://security-tracker.debian.org/tracker/CVE-2026-48818  
              python-starlette | CVE-2026-48817   | https://security-tracker.debian.org/tracker/CVE-2026-48817  
              python-starlette | CVE-2026-54282   | https://security-tracker.debian.org/tracker/CVE-2026-54282  
              python-starlette | CVE-2026-54283   | https://security-tracker.debian.org/tracker/CVE-2026-54283  
              python-starlette | CVE-2026-48710   | https://security-tracker.debian.org/tracker/CVE-2026-48710  
                python-tornado | CVE-2026-35536   | https://security-tracker.debian.org/tracker/CVE-2026-35536  
                python-tornado | CVE-2026-31958   | https://security-tracker.debian.org/tracker/CVE-2026-31958  
                python-urllib3 | CVE-2026-97688   | https://security-tracker.debian.org/tracker/CVE-2026-97688  
                python-urllib3 | CVE-2026-97689   | https://security-tracker.debian.org/tracker/CVE-2026-97689  
                python-urllib3 | CVE-2026-97687   | https://security-tracker.debian.org/tracker/CVE-2026-97687  
               python-werkzeug | CVE-2025-66221   | https://security-tracker.debian.org/tracker/CVE-2025-66221  
               python-werkzeug | CVE-2026-21860   | https://security-tracker.debian.org/tracker/CVE-2026-21860  
               python-werkzeug | CVE-2026-27199   | https://security-tracker.debian.org/tracker/CVE-2026-27199  
                       python3 | CVE-2025-13837   | https://security-tracker.debian.org/tracker/CVE-2025-13837  
                       python3 | CVE-2025-12781   | https://security-tracker.debian.org/tracker/CVE-2025-12781  
                       python3 | CVE-2025-13462   | https://security-tracker.debian.org/tracker/CVE-2025-13462  
                       python3 | CVE-2025-12084   | https://security-tracker.debian.org/tracker/CVE-2025-12084  
                       python3 | CVE-2026-7210    | https://security-tracker.debian.org/tracker/CVE-2026-7210   
                       python3 | CVE-2026-6019    | https://security-tracker.debian.org/tracker/CVE-2026-6019   
                       python3 | CVE-2026-3644    | https://security-tracker.debian.org/tracker/CVE-2026-3644   
                       python3 | CVE-2026-4519    | https://security-tracker.debian.org/tracker/CVE-2026-4519   
                       python3 | CVE-2026-3087    | https://security-tracker.debian.org/tracker/CVE-2026-3087   
                          qemu | CVE-2021-20255   | https://security-tracker.debian.org/tracker/CVE-2021-20255  
                          qemu | CVE-2023-1386    | https://security-tracker.debian.org/tracker/CVE-2023-1386   
                          qemu | CVE-2025-54566   | https://security-tracker.debian.org/tracker/CVE-2025-54566  
                          qemu | CVE-2025-54567   | https://security-tracker.debian.org/tracker/CVE-2025-54567  
                qt6declarative | CVE-2025-14576   | https://security-tracker.debian.org/tracker/CVE-2025-14576  
                        ranger | CVE-2024-55532   | https://security-tracker.debian.org/tracker/CVE-2024-55532  
                        ranger | CVE-2025-59059   | https://security-tracker.debian.org/tracker/CVE-2025-59059  
                        ranger | CVE-2025-59060   | https://security-tracker.debian.org/tracker/CVE-2025-59060  
                        ranger | CVE-2026-65948   | https://security-tracker.debian.org/tracker/CVE-2026-65948  
                        ranger | CVE-2026-65945   | https://security-tracker.debian.org/tracker/CVE-2026-65945  
                        ranger | CVE-2026-65942   | https://security-tracker.debian.org/tracker/CVE-2026-65942  
                        ranger | CVE-2026-28672   | https://security-tracker.debian.org/tracker/CVE-2026-28672  
                        ranger | CVE-2026-42537   | https://security-tracker.debian.org/tracker/CVE-2026-42537  
                        ranger | CVE-2026-40920   | https://security-tracker.debian.org/tracker/CVE-2026-40920  
                        ranger | CVE-2026-55799   | https://security-tracker.debian.org/tracker/CVE-2026-55799  
                        ranger | CVE-2026-55814   | https://security-tracker.debian.org/tracker/CVE-2026-55814  
                        ranger | CVE-2026-44416   | https://security-tracker.debian.org/tracker/CVE-2026-44416  
                        ranger | CVE-2026-32227   | https://security-tracker.debian.org/tracker/CVE-2026-32227  
                       rsyslog | CVE-2026-129837  | https://security-tracker.debian.org/tracker/CVE-2026-129837 
                          runc | CVE-2026-41579   | https://security-tracker.debian.org/tracker/CVE-2026-41579  
                        samba4 | CVE-2011-2411    | https://security-tracker.debian.org/tracker/CVE-2011-2411   
                           sdl | CVE-2019-7575    | https://security-tracker.debian.org/tracker/CVE-2019-7575   
                           sdl | CVE-2019-7573    | https://security-tracker.debian.org/tracker/CVE-2019-7573   
                           sdl | CVE-2019-7574    | https://security-tracker.debian.org/tracker/CVE-2019-7574   
                           sdl | CVE-2019-7576    | https://security-tracker.debian.org/tracker/CVE-2019-7576   
                           sdl | CVE-2019-7578    | https://security-tracker.debian.org/tracker/CVE-2019-7578   
                           sdl | CVE-2019-7572    | https://security-tracker.debian.org/tracker/CVE-2019-7572   
                           sdl | CVE-2019-7577    | https://security-tracker.debian.org/tracker/CVE-2019-7577   
                           sdl | CVE-2019-7637    | https://security-tracker.debian.org/tracker/CVE-2019-7637   
                           sdl | CVE-2019-7636    | https://security-tracker.debian.org/tracker/CVE-2019-7636   
                           sdl | CVE-2019-7635    | https://security-tracker.debian.org/tracker/CVE-2019-7635   
                           sdl | CVE-2019-7638    | https://security-tracker.debian.org/tracker/CVE-2019-7638   
                           sdl | CVE-2019-14906   | https://security-tracker.debian.org/tracker/CVE-2019-14906  
                           sdl | CVE-2019-13616   | https://security-tracker.debian.org/tracker/CVE-2019-13616  
                    sdl2_image | CVE-2026-35444   | https://security-tracker.debian.org/tracker/CVE-2026-35444  
                     sdl_image | CVE-2026-35444   | https://security-tracker.debian.org/tracker/CVE-2026-35444  
                         smack | CVE-2014-0364    | https://security-tracker.debian.org/tracker/CVE-2014-0364   
                         smack | CVE-2014-0363    | https://security-tracker.debian.org/tracker/CVE-2014-0363   
                         smack | CVE-2016-10027   | https://security-tracker.debian.org/tracker/CVE-2016-10027  
                        sqlite | CVE-2026-119379  | https://security-tracker.debian.org/tracker/CVE-2026-119379 
                        sqlite | CVE-2026-119377  | https://security-tracker.debian.org/tracker/CVE-2026-119377 
                        sqlite | CVE-2026-119376  | https://security-tracker.debian.org/tracker/CVE-2026-119376 
                        sqlite | CVE-2026-119371  | https://security-tracker.debian.org/tracker/CVE-2026-119371 
                        sqlite | CVE-2026-119373  | https://security-tracker.debian.org/tracker/CVE-2026-119373 
                        sqlite | CVE-2026-119375  | https://security-tracker.debian.org/tracker/CVE-2026-119375 
                        sqlite | CVE-2026-119378  | https://security-tracker.debian.org/tracker/CVE-2026-119378 
                        sqlite | CVE-2026-119374  | https://security-tracker.debian.org/tracker/CVE-2026-119374 
                        sqlite | CVE-2026-119372  | https://security-tracker.debian.org/tracker/CVE-2026-119372 
                        sqlite | CVE-2026-119591  | https://security-tracker.debian.org/tracker/CVE-2026-119591 
                        sqlite | CVE-2026-119586  | https://security-tracker.debian.org/tracker/CVE-2026-119586 
                         squid | CVE-2026-32748   | https://security-tracker.debian.org/tracker/CVE-2026-32748  
                    strongswan | CVE-2026-78132   | https://security-tracker.debian.org/tracker/CVE-2026-78132  
                    strongswan | CVE-2026-78126   | https://security-tracker.debian.org/tracker/CVE-2026-78126  
                    strongswan | CVE-2026-78131   | https://security-tracker.debian.org/tracker/CVE-2026-78131  
                    strongswan | CVE-2026-78123   | https://security-tracker.debian.org/tracker/CVE-2026-78123  
                    strongswan | CVE-2026-78135   | https://security-tracker.debian.org/tracker/CVE-2026-78135  
                    strongswan | CVE-2026-78134   | https://security-tracker.debian.org/tracker/CVE-2026-78134  
                    strongswan | CVE-2026-78124   | https://security-tracker.debian.org/tracker/CVE-2026-78124  
                    strongswan | CVE-2026-78127   | https://security-tracker.debian.org/tracker/CVE-2026-78127  
                    strongswan | CVE-2026-78130   | https://security-tracker.debian.org/tracker/CVE-2026-78130  
                    strongswan | CVE-2026-78129   | https://security-tracker.debian.org/tracker/CVE-2026-78129  
                     syslog-ng | CVE-2022-38725   | https://security-tracker.debian.org/tracker/CVE-2022-38725  
                       systemd | CVE-2026-40226   | https://security-tracker.debian.org/tracker/CVE-2026-40226  
                       systemd | CVE-2026-40225   | https://security-tracker.debian.org/tracker/CVE-2026-40225  
                       systemd | CVE-2026-29111   | https://security-tracker.debian.org/tracker/CVE-2026-29111  
                           tar | CVE-2026-18508   | https://security-tracker.debian.org/tracker/CVE-2026-18508  
                           tar | CVE-2026-18477   | https://security-tracker.debian.org/tracker/CVE-2026-18477  
                   timescaledb | CVE-2026-70633   | https://security-tracker.debian.org/tracker/CVE-2026-70633  
                   timescaledb | CVE-2026-70635   | https://security-tracker.debian.org/tracker/CVE-2026-70635  
                   timescaledb | CVE-2026-70634   | https://security-tracker.debian.org/tracker/CVE-2026-70634  
                     tinyproxy | CVE-2026-31842   | https://security-tracker.debian.org/tracker/CVE-2026-31842  
                           tor | CVE-2017-16541   | https://security-tracker.debian.org/tracker/CVE-2017-16541  
                   uboot-tools | CVE-2022-2347    | https://security-tracker.debian.org/tracker/CVE-2022-2347   
                   uboot-tools | CVE-2022-30767   | https://security-tracker.debian.org/tracker/CVE-2022-30767  
                   uboot-tools | CVE-2022-33103   | https://security-tracker.debian.org/tracker/CVE-2022-33103  
                   uboot-tools | CVE-2022-34835   | https://security-tracker.debian.org/tracker/CVE-2022-34835  
                   uboot-tools | CVE-2024-42040   | https://security-tracker.debian.org/tracker/CVE-2024-42040  
                   uboot-tools | CVE-2024-57259   | https://security-tracker.debian.org/tracker/CVE-2024-57259  
                   uboot-tools | CVE-2024-57254   | https://security-tracker.debian.org/tracker/CVE-2024-57254  
                   uboot-tools | CVE-2024-57257   | https://security-tracker.debian.org/tracker/CVE-2024-57257  
                   uboot-tools | CVE-2024-57258   | https://security-tracker.debian.org/tracker/CVE-2024-57258  
                   uboot-tools | CVE-2024-57255   | https://security-tracker.debian.org/tracker/CVE-2024-57255  
                   uboot-tools | CVE-2024-57256   | https://security-tracker.debian.org/tracker/CVE-2024-57256  
                   uboot-tools | CVE-2026-29009   | https://security-tracker.debian.org/tracker/CVE-2026-29009  
                   uboot-tools | CVE-2026-29008   | https://security-tracker.debian.org/tracker/CVE-2026-29008  
                   uboot-tools | CVE-2026-29007   | https://security-tracker.debian.org/tracker/CVE-2026-29007  
                   uboot-tools | CVE-2026-46728   | https://security-tracker.debian.org/tracker/CVE-2026-46728  
                         unrar | CVE-2022-30333   | https://security-tracker.debian.org/tracker/CVE-2022-30333  
                           upx | CVE-2023-23456   | https://security-tracker.debian.org/tracker/CVE-2023-23456  
                           upx | CVE-2023-23457   | https://security-tracker.debian.org/tracker/CVE-2023-23457  
                           upx | CVE-2024-3209    | https://security-tracker.debian.org/tracker/CVE-2024-3209   
                           upx | CVE-2025-2849    | https://security-tracker.debian.org/tracker/CVE-2025-2849   
               util-linux-libs | CVE-2026-13595   | https://security-tracker.debian.org/tracker/CVE-2026-13595  
               util-linux-libs | CVE-2026-27456   | https://security-tracker.debian.org/tracker/CVE-2026-27456  
                          wget | CVE-2026-58472   | https://security-tracker.debian.org/tracker/CVE-2026-58472  
                           xen | CVE-2014-3672    | https://security-tracker.debian.org/tracker/CVE-2014-3672   
                           xen | CVE-2015-7504    | https://security-tracker.debian.org/tracker/CVE-2015-7504   
                           xen | CVE-2016-9383    | https://security-tracker.debian.org/tracker/CVE-2016-9383   
                           xen | CVE-2016-9380    | https://security-tracker.debian.org/tracker/CVE-2016-9380   
                           xen | CVE-2016-9386    | https://security-tracker.debian.org/tracker/CVE-2016-9386   
                           xen | CVE-2016-9379    | https://security-tracker.debian.org/tracker/CVE-2016-9379   
                           xen | CVE-2017-12134   | https://security-tracker.debian.org/tracker/CVE-2017-12134  
                           xen | CVE-2017-12137   | https://security-tracker.debian.org/tracker/CVE-2017-12137  
                           xen | CVE-2017-12135   | https://security-tracker.debian.org/tracker/CVE-2017-12135  
                           xen | CVE-2018-5244    | https://security-tracker.debian.org/tracker/CVE-2018-5244   
                           xen | CVE-2021-28697   | https://security-tracker.debian.org/tracker/CVE-2021-28697  
                           xen | CVE-2021-28696   | https://security-tracker.debian.org/tracker/CVE-2021-28696  
                           xen | CVE-2021-28695   | https://security-tracker.debian.org/tracker/CVE-2021-28695  
                           xen | CVE-2021-28693   | https://security-tracker.debian.org/tracker/CVE-2021-28693  
                           xen | CVE-2021-28698   | https://security-tracker.debian.org/tracker/CVE-2021-28698  
                           xen | CVE-2021-28699   | https://security-tracker.debian.org/tracker/CVE-2021-28699  
                           xen | CVE-2021-28694   | https://security-tracker.debian.org/tracker/CVE-2021-28694  
                           xen | CVE-2021-28690   | https://security-tracker.debian.org/tracker/CVE-2021-28690  
                           xen | CVE-2021-28687   | https://security-tracker.debian.org/tracker/CVE-2021-28687  
                           xen | CVE-2021-28692   | https://security-tracker.debian.org/tracker/CVE-2021-28692  
                           xen | CVE-2021-28707   | https://security-tracker.debian.org/tracker/CVE-2021-28707  
                           xen | CVE-2021-28700   | https://security-tracker.debian.org/tracker/CVE-2021-28700  
                           xen | CVE-2021-28708   | https://security-tracker.debian.org/tracker/CVE-2021-28708  
                           xen | CVE-2021-28701   | https://security-tracker.debian.org/tracker/CVE-2021-28701  
                           xen | CVE-2021-28704   | https://security-tracker.debian.org/tracker/CVE-2021-28704  
                           xen | CVE-2021-28703   | https://security-tracker.debian.org/tracker/CVE-2021-28703  
                           xen | CVE-2021-28702   | https://security-tracker.debian.org/tracker/CVE-2021-28702  
                           xen | CVE-2021-26313   | https://security-tracker.debian.org/tracker/CVE-2021-26313  
                           xen | CVE-2021-26314   | https://security-tracker.debian.org/tracker/CVE-2021-26314  
                           xen | CVE-2022-26357   | https://security-tracker.debian.org/tracker/CVE-2022-26357  
                           xen | CVE-2022-26363   | https://security-tracker.debian.org/tracker/CVE-2022-26363  
                           xen | CVE-2022-26364   | https://security-tracker.debian.org/tracker/CVE-2022-26364  
                           xen | CVE-2022-26362   | https://security-tracker.debian.org/tracker/CVE-2022-26362  
                           xen | CVE-2022-23033   | https://security-tracker.debian.org/tracker/CVE-2022-23033  
                           xen | CVE-2022-23035   | https://security-tracker.debian.org/tracker/CVE-2022-23035  
                           xen | CVE-2022-21125   | https://security-tracker.debian.org/tracker/CVE-2022-21125  
                           xen | CVE-2022-21166   | https://security-tracker.debian.org/tracker/CVE-2022-21166  
                           xen | CVE-2022-21123   | https://security-tracker.debian.org/tracker/CVE-2022-21123  
                           xen | CVE-2022-21127   | https://security-tracker.debian.org/tracker/CVE-2022-21127  
                           xen | CVE-2022-42332   | https://security-tracker.debian.org/tracker/CVE-2022-42332  
                           xen | CVE-2022-42324   | https://security-tracker.debian.org/tracker/CVE-2022-42324  
                           xen | CVE-2022-42319   | https://security-tracker.debian.org/tracker/CVE-2022-42319  
                           xen | CVE-2022-42325   | https://security-tracker.debian.org/tracker/CVE-2022-42325  
                           xen | CVE-2022-42331   | https://security-tracker.debian.org/tracker/CVE-2022-42331  
                           xen | CVE-2022-42326   | https://security-tracker.debian.org/tracker/CVE-2022-42326  
                           xen | CVE-2022-42333   | https://security-tracker.debian.org/tracker/CVE-2022-42333  
                           xen | CVE-2022-42334   | https://security-tracker.debian.org/tracker/CVE-2022-42334  
                           xen | CVE-2022-33746   | https://security-tracker.debian.org/tracker/CVE-2022-33746  
                           xen | CVE-2022-33747   | https://security-tracker.debian.org/tracker/CVE-2022-33747  
                           xen | CVE-2022-33745   | https://security-tracker.debian.org/tracker/CVE-2022-33745  
                           xen | CVE-2022-33748   | https://security-tracker.debian.org/tracker/CVE-2022-33748  
                           xen | CVE-2023-46839   | https://security-tracker.debian.org/tracker/CVE-2023-46839  
                           xen | CVE-2023-46842   | https://security-tracker.debian.org/tracker/CVE-2023-46842  
                           xen | CVE-2023-46836   | https://security-tracker.debian.org/tracker/CVE-2023-46836  
                           xen | CVE-2023-46841   | https://security-tracker.debian.org/tracker/CVE-2023-46841  
                           xen | CVE-2023-46835   | https://security-tracker.debian.org/tracker/CVE-2023-46835  
                           xen | CVE-2023-46837   | https://security-tracker.debian.org/tracker/CVE-2023-46837  
                           xen | CVE-2023-34322   | https://security-tracker.debian.org/tracker/CVE-2023-34322  
                           xen | CVE-2023-34325   | https://security-tracker.debian.org/tracker/CVE-2023-34325  
                           xen | CVE-2023-34320   | https://security-tracker.debian.org/tracker/CVE-2023-34320  
                           xen | CVE-2023-34319   | https://security-tracker.debian.org/tracker/CVE-2023-34319  
                           xen | CVE-2023-34323   | https://security-tracker.debian.org/tracker/CVE-2023-34323  
                           xen | CVE-2023-34326   | https://security-tracker.debian.org/tracker/CVE-2023-34326  
                           xen | CVE-2023-34327   | https://security-tracker.debian.org/tracker/CVE-2023-34327  
                           xen | CVE-2023-34321   | https://security-tracker.debian.org/tracker/CVE-2023-34321  
                           xen | CVE-2024-31142   | https://security-tracker.debian.org/tracker/CVE-2024-31142  
                           xen | CVE-2024-31143   | https://security-tracker.debian.org/tracker/CVE-2024-31143  
                           xen | CVE-2024-31145   | https://security-tracker.debian.org/tracker/CVE-2024-31145  
                           xen | CVE-2024-45817   | https://security-tracker.debian.org/tracker/CVE-2024-45817  
                           xen | CVE-2024-45819   | https://security-tracker.debian.org/tracker/CVE-2024-45819  
                           xen | CVE-2024-45818   | https://security-tracker.debian.org/tracker/CVE-2024-45818  
                           xen | CVE-2025-27465   | https://security-tracker.debian.org/tracker/CVE-2025-27465  
                           xen | CVE-2025-27466   | https://security-tracker.debian.org/tracker/CVE-2025-27466  
                           xen | CVE-2025-58143   | https://security-tracker.debian.org/tracker/CVE-2025-58143  
                           xen | CVE-2025-58145   | https://security-tracker.debian.org/tracker/CVE-2025-58145  
                           xen | CVE-2025-58142   | https://security-tracker.debian.org/tracker/CVE-2025-58142  
                           xen | CVE-2025-58144   | https://security-tracker.debian.org/tracker/CVE-2025-58144  
                           xen | CVE-2025-58149   | https://security-tracker.debian.org/tracker/CVE-2025-58149  
                           xen | CVE-2025-1713    | https://security-tracker.debian.org/tracker/CVE-2025-1713   
                           xen | CVE-2026-23558   | https://security-tracker.debian.org/tracker/CVE-2026-23558  
                           xen | CVE-2026-23553   | https://security-tracker.debian.org/tracker/CVE-2026-23553  
                           xen | CVE-2026-23557   | https://security-tracker.debian.org/tracker/CVE-2026-23557  
           xserver_xorg-server | CVE-2023-5574    | https://security-tracker.debian.org/tracker/CVE-2023-5574   
           xserver_xorg-server | CVE-2026-56000   | https://security-tracker.debian.org/tracker/CVE-2026-56000  
           xserver_xorg-server | CVE-2026-55999   | https://security-tracker.debian.org/tracker/CVE-2026-55999  
                          yajl | CVE-2023-33460   | https://security-tracker.debian.org/tracker/CVE-2023-33460  
                          yasm | CVE-2021-33464   | https://security-tracker.debian.org/tracker/CVE-2021-33464  
                          yasm | CVE-2021-33467   | https://security-tracker.debian.org/tracker/CVE-2021-33467  
                          yasm | CVE-2021-33455   | https://security-tracker.debian.org/tracker/CVE-2021-33455  
                          yasm | CVE-2021-33458   | https://security-tracker.debian.org/tracker/CVE-2021-33458  
                          yasm | CVE-2021-33461   | https://security-tracker.debian.org/tracker/CVE-2021-33461  
                          yasm | CVE-2021-33457   | https://security-tracker.debian.org/tracker/CVE-2021-33457  
                          yasm | CVE-2021-33465   | https://security-tracker.debian.org/tracker/CVE-2021-33465  
                          yasm | CVE-2021-33460   | https://security-tracker.debian.org/tracker/CVE-2021-33460  
                          yasm | CVE-2021-33462   | https://security-tracker.debian.org/tracker/CVE-2021-33462  
                          yasm | CVE-2021-33463   | https://security-tracker.debian.org/tracker/CVE-2021-33463  
                          yasm | CVE-2021-33466   | https://security-tracker.debian.org/tracker/CVE-2021-33466  
                          yasm | CVE-2021-33468   | https://security-tracker.debian.org/tracker/CVE-2021-33468  
                          yasm | CVE-2021-33456   | https://security-tracker.debian.org/tracker/CVE-2021-33456  
                          yasm | CVE-2021-33459   | https://security-tracker.debian.org/tracker/CVE-2021-33459  
                          yasm | CVE-2023-51258   | https://security-tracker.debian.org/tracker/CVE-2023-51258  
                          yasm | CVE-2023-31973   | https://security-tracker.debian.org/tracker/CVE-2023-31973  
                          yasm | CVE-2023-31974   | https://security-tracker.debian.org/tracker/CVE-2023-31974  
                          yasm | CVE-2023-31972   | https://security-tracker.debian.org/tracker/CVE-2023-31972  
                          zeek | CVE-2026-60109   | https://security-tracker.debian.org/tracker/CVE-2026-60109  
                          zeek | CVE-2026-60108   | https://security-tracker.debian.org/tracker/CVE-2026-60108  


-- 
https://autobuild.buildroot.org
_______________________________________________
buildroot mailing list
buildroot@buildroot.org
https://lists.buildroot.org/mailman/listinfo/buildroot
